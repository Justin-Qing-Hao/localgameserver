// CG1 的 ByteArray.writeObject 子集。每次调用独立维护 AMF3 字符串、对象和动态类引用。
'use strict';

module.exports = function encode(root, limit = 64 * 1024 * 1024) {
    const strings = new Map(), objects = new Map();
    let dynamicTrait = false, data = Buffer.allocUnsafe(Math.min(4096, limit)), pos = 0;

    function reserve(n) {
        if (pos + n > limit) throw new Error('编码后的数据超过大小上限');
        if (pos + n <= data.length) return;
        const next = Buffer.allocUnsafe(Math.min(limit, Math.max(data.length * 2, pos + n)));
        data.copy(next, 0, 0, pos);
        data = next;
    }

    function byte(n) {
        reserve(1);
        data[pos++] = n;
    }

    // 前三字节各携带 7 位，第四字节携带剩余 8 位。
    function u29(n) {
        if (n >= 0x200000) {
            byte((n >>> 22) | 128);
            byte((n >>> 15) | 128);
            byte((n >>> 8) | 128);
            byte(n);
        } else {
            if (n >= 0x4000) byte((n >>> 14) | 128);
            if (n >= 0x80) byte((n >>> 7) | 128);
            byte(n & 127);
        }
    }

    function string(s) {
        if (!s) return byte(1);
        if (strings.has(s)) return u29(strings.get(s) * 2);
        strings.set(s, strings.size);
        const length = Buffer.byteLength(s);
        reserve(length + 4);
        u29(length * 2 + 1);
        pos += data.write(s, pos, length, 'utf8');
    }

    function write(value, depth) {
        if (depth >= 64) throw new Error('对象嵌套过深');
        if (value === null) return byte(1);
        if (typeof value === 'boolean') return byte(value ? 3 : 2);
        if (typeof value === 'string') {
            byte(6);
            return string(value);
        }
        if (typeof value === 'number') {
            if (!Number.isFinite(value)) throw new Error('数值超出范围');
            if (Number.isInteger(value) && value >= -0x10000000 && value < 0x10000000 && !Object.is(value, -0)) {
                byte(4);
                return u29(value & 0x1fffffff);
            }
            byte(5);
            reserve(8);
            data.writeDoubleBE(value, pos);
            pos += 8;
            return;
        }
        if (typeof value !== 'object') throw new Error('无效的 AMF3 值');
        const type = Buffer.isBuffer(value) ? 12 : Array.isArray(value) ? 9 : 10;
        byte(type);
        if (objects.has(value)) return u29(objects.get(value) * 2);
        objects.set(value, objects.size);
        if (type === 12) {
            u29(value.length * 2 + 1);
            reserve(value.length);
            pos += value.copy(data, pos);
        } else if (type === 9) {
            u29(value.length * 2 + 1);
            string('');
            for (const item of value) write(item, depth + 1);
        } else {
            if (dynamicTrait) u29(1); // 复用第 0 个匿名动态类型
            else {
                u29(11);
                string('');
                dynamicTrait = true;
            }
            for (const key of Object.keys(value)) {
                if (!key) throw new Error('AMF3 的动态对象不支持空字段名');
                string(key);
                write(value[key], depth + 1);
            }
            string('');
        }
    }
    write(root, 0);
    return data.subarray(0, pos);
};
