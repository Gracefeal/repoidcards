program PExp_ine;

uses
  Vcl.Forms,
  Principal in 'Principal.pas' {f_principal},
  Estados in 'Estados.pas' {f_estados},
  Modulos in 'Modulos.pas' {Modulo: TDataModule},
  Regiones in 'Regiones.pas' {f_regiones},
  Empleados in 'Empleados.pas' {f_empleados},
  Bitacora in 'Bitacora.pas' {f_login};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tf_login, f_login);
  Application.CreateForm(Tf_principal, f_principal);
  Application.CreateForm(Tf_estados, f_estados);
  Application.CreateForm(TModulo, Modulo);
  Application.CreateForm(Tf_regiones, f_regiones);
  Application.CreateForm(Tf_empleados, f_empleados);
  Application.Run;
end.
