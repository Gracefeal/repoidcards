unit Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus;

type
  Tf_principal = class(TForm)
    MainMenu1: TMainMenu;
    Registrosdepersonas1: TMenuItem;
    Datosdepersonas1: TMenuItem;
    ramite1: TMenuItem;
    Herramientas1: TMenuItem;
    Reporte1: TMenuItem;
    Respaldo1: TMenuItem;
    Sa1: TMenuItem;
    Estados1: TMenuItem;
    Regiones1: TMenuItem;
    Registrodeempleados2: TMenuItem;
    procedure Sa1Click(Sender: TObject);
    procedure Estados1Click(Sender: TObject);
    procedure Regiones1Click(Sender: TObject);
    procedure Registrodeempleados2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  f_principal: Tf_principal;

implementation

{$R *.dfm}

uses Estados, Regiones, Empleados;

procedure Tf_principal.Estados1Click(Sender: TObject);
begin
     f_estados.show;
     f_principal.CloseModal;
end;

procedure Tf_principal.Regiones1Click(Sender: TObject);
begin
f_regiones.show;
     f_principal.CloseModal;
end;

procedure Tf_principal.Registrodeempleados2Click(Sender: TObject);
begin
  f_empleados.show;
     f_principal.CloseModal;
end;

procedure Tf_principal.Sa1Click(Sender: TObject);
begin
 Close;
end;

end.
