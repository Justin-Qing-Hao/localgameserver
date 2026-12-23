using System.Diagnostics;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.Versioning;

[assembly: AssemblyCompany("LocalGameServer")]
[assembly: AssemblyConfiguration("Release")]
[assembly: AssemblyFileVersion("1.0.0.0")]
[assembly: AssemblyInformationalVersion("1.0.0")]
[assembly: AssemblyProduct("LocalGameServer")]
[assembly: AssemblyTitle("LocalGameServer")]
[assembly: AssemblyVersion("1.0.0.0")]

// 两个测试程序直接引用服务端程序集，保证回归执行的业务逻辑与发布项目一致。
[assembly: InternalsVisibleTo("StageChecks")]
[assembly: InternalsVisibleTo("NetworkChecks")]
[assembly: InternalsVisibleTo("LicenseChecks")]
