using Microsoft.Data.Sqlite;
using System.Security.Cryptography;
using Licensing;

internal sealed class LicenseStore
{
    private readonly string connection;
    private SqliteConnection Open()
    {
        var db = new SqliteConnection(connection);
        db.Open();
        return db;
    }

    internal LicenseStore(string directory, bool init)
    {
        connection = new SqliteConnectionStringBuilder {
            DataSource=Path.Combine(directory,"licenses.db"),
            Mode=init ? SqliteOpenMode.ReadWriteCreate : SqliteOpenMode.ReadWrite,
            Pooling=false
        }.ToString();
        using var db = Open();
        using var cmd = db.CreateCommand();
        cmd.CommandText = init ? """
            CREATE TABLE licenses(
                id INTEGER PRIMARY KEY, machine TEXT NOT NULL, proof TEXT UNIQUE NOT NULL,
                tail TEXT NOT NULL, note TEXT NOT NULL, issued TEXT NOT NULL,
                firstUse TEXT, lastSeen TEXT, revoked TEXT);
            CREATE UNIQUE INDEX one_live_code ON licenses(machine) WHERE revoked IS NULL;
            """ : "SELECT id FROM licenses LIMIT 1";
        cmd.ExecuteNonQuery();
        // 旧库使用 INTEGER PRIMARY KEY。删除最大编号后 SQLite 会复用它，
        // 只记录已删除的最大编号，避免旧页面误操作同号的新授权。
        cmd.CommandText = """
            CREATE TABLE IF NOT EXISTS license_counter (
                singleton INTEGER PRIMARY KEY CHECK(singleton=1), last_deleted INTEGER NOT NULL);
            """;
        cmd.ExecuteNonQuery();
    }

    internal IResult Issue(string machine, string note)
    {
        // 同一台机器只允许一条有效授权。数据库只保留摘要及末六位。
        string code = Convert.ToHexString(RandomNumberGenerator.GetBytes(16));
        using var db = Open();
        using var cmd = db.CreateCommand();
        cmd.CommandText = """
            INSERT INTO licenses(id,machine,proof,tail,note,issued)
            VALUES(max(coalesce((SELECT max(id) FROM licenses),0),
                       coalesce((SELECT last_deleted FROM license_counter WHERE singleton=1),0))+1,
                   $machine,$proof,$tail,$note,datetime('now'))
            ON CONFLICT DO NOTHING RETURNING id
            """;
        cmd.Parameters.AddWithValue("$machine",machine);
        cmd.Parameters.AddWithValue("$proof",StoredProof(LicenseQuery.Digest(code)));
        cmd.Parameters.AddWithValue("$tail",code[^6..]);
        cmd.Parameters.AddWithValue("$note",note);
        if (cmd.ExecuteScalar() is not long id) return Results.Conflict();
        return Results.Ok(new {id,code=string.Join("-",code.Chunk(4).Select(x=>new string(x)))});
    }

    internal bool Revoke(long id)
    {
        using var db = Open();
        using var cmd = db.CreateCommand();
        cmd.CommandText = "UPDATE licenses SET revoked=datetime('now') WHERE id=$id AND revoked IS NULL";
        cmd.Parameters.AddWithValue("$id",id);
        return cmd.ExecuteNonQuery()==1;
    }

    internal bool Delete(long id)
    {
        using var db = Open();
        using var transaction = db.BeginTransaction();
        using var cmd = db.CreateCommand();
        cmd.Transaction = transaction;
        cmd.Parameters.AddWithValue("$id",id);
        cmd.CommandText = "DELETE FROM licenses WHERE id=$id";
        if (cmd.ExecuteNonQuery()!=1) return false;
        cmd.CommandText = """
            INSERT INTO license_counter(singleton,last_deleted) VALUES(1,$id)
            ON CONFLICT(singleton) DO UPDATE SET last_deleted=max(last_deleted,excluded.last_deleted)
            """;
        cmd.ExecuteNonQuery();
        transaction.Commit();
        return true;
    }

    // 数据库内容不能直接当作玩家校验凭据提交。
    private static string StoredProof(string proof) => LicenseQuery.Digest("ZM5/verify/v1/"+proof);

    internal bool Verify(LicenseQuery query)
    {
        // 条件更新与作废串行提交，已作废的记录不会因重试恢复。
        using var db = Open();
        using var cmd = db.CreateCommand();
        cmd.CommandText = """
            UPDATE licenses SET firstUse=coalesce(firstUse,datetime('now')), lastSeen=datetime('now')
            WHERE proof=$proof AND machine=$machine AND revoked IS NULL
            """;
        cmd.Parameters.AddWithValue("$machine",query.Machine);
        cmd.Parameters.AddWithValue("$proof",StoredProof(query.Proof));
        return cmd.ExecuteNonQuery()==1;
    }

    internal List<object> List()
    {
        using var db = Open();
        using var cmd = db.CreateCommand();
        cmd.CommandText = "SELECT id,machine,tail,note,issued,firstUse,lastSeen,revoked FROM licenses ORDER BY id DESC";
        using var reader = cmd.ExecuteReader();
        var rows = new List<object>();
        while(reader.Read())
        {
            string At(int i) => reader.IsDBNull(i) ? "" : reader.GetString(i);
            rows.Add(new {id=reader.GetInt64(0),machine=At(1),tail=At(2),note=At(3),
                issued=At(4),firstUse=At(5),lastSeen=At(6),revoked=At(7)});
        }
        return rows;
    }
}
