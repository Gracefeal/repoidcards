unit Bitacora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Mask;

type
  Tf_login = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Tipo: TLabel;
    Clave_e: TMaskEdit;
    Tipo_e: TComboBox;
    Panel1: TPanel;
    b_ingresar: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    procedure b_ingresarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  f_login: Tf_login;

implementation

{$R *.dfm}

uses Modulos, Principal;

procedure Tf_login.b_ingresarClick(Sender: TObject);
begin
Modulo.Empleados_f1.close;
Modulo.Empleados_f1.SQL.Text:='Select * from Empleados_f1 where clave_e=:Pclave_e;';
Modulo.Empleados_f1.ParamByName('Pclave_e').AsInteger:=StrToInt(clave_e.Text);
Modulo.Empleados_f1.Open;

if (Modulo.Empleados_f1.RecordCount<>0) and (tipo_e.Text='ADMINISTRADOR') then
begin
  f_principal.show;
  f_login.CloseModal;
end
else if (Modulo.Empleados_f1.RecordCount<>0) and (tipo_e.Text='COMUN') then
begin
  f_principal.Herramientas1.Visible:=False;
  f_principal.Show;
  f_login.CloseModal;
end
else if (Modulo.Empleados_f1.RecordCount<>0) and (tipo_e.Text='GERENTE') then
   begin
  f_principal.Herramientas1.Visible:=False;
  f_principal.Show;
  f_login.CloseModal;
   end;
end;

end.
