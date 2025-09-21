unit Estados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Menus;

type
  Tf_estados = class(TForm)
    GroupBox1: TGroupBox;
    No_estado: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Estado: TComboBox;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    Guardar: TSpeedButton;
    Buscar: TSpeedButton;
    Actualizar: TSpeedButton;
    Eliminar: TSpeedButton;
    Limpiar: TSpeedButton;
    Salir: TSpeedButton;
    MainMenu1: TMainMenu;
    Regiones1: TMenuItem;
    Salir1: TMenuItem;
    procedure SalirClick(Sender: TObject);
    procedure GuardarClick(Sender: TObject);
    procedure LimpiarClick(Sender: TObject);
    procedure BuscarClick(Sender: TObject);
    procedure Regiones1Click(Sender: TObject);
    procedure OneCellClick(Column: TColumn);
    procedure ActualizarClick(Sender: TObject);
    procedure EliminarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  f_estados: Tf_estados;

implementation

{$R *.dfm}

uses Principal, Modulos, Regiones;

procedure Tf_estados.ActualizarClick(Sender: TObject);
begin
Modulo.Estados.SQL.Text:='Update Estados set estado =:Pestado where no_estado=:Pno_estado;';
Modulo.Estados.ParamByName('Pno_estado').AsInteger:=StrToInt(no_estado.Text);
Modulo.Estados.ParamByName('Pestado').AsString:=estado.Text;
Modulo.Estados.ExecSQL;
showmessage('Registro Actualizado');
Limpiar.Click;
Buscar.Click;
end;

procedure Tf_estados.BuscarClick(Sender: TObject);
begin
Modulo.Estados.Close;
Modulo.Estados.SQL.Text:='Select * from Estados';
Modulo.Estados.Open;

if Modulo.Estados.RecordCount<>0 then
begin
  Actualizar.Enabled:=true;
  Eliminar.Enabled:=true;
  Guardar.Enabled:=false;
end

end;

procedure Tf_estados.EliminarClick(Sender: TObject);
begin
if messageDlg('¿Realmente desea eliminar el Registro?', mtConfirmation, mbYesNoCancel,0)=mrYes then
begin

  modulo.Vista.Close;
  Modulo.Vista.SQL.Text:='Select * from v_regest where No_estado=:PNoestado';
  Modulo.Vista.ParamByName('PNoestado').AsInteger:=StrToInt(No_estado.Text);
  Modulo.Vista.Open;
    showmessage('Registro eliminado con exito');

  if modulo.Vista.RecordCount<>0 then
    begin
      showmessage('El id de estado esta siendo usado en la tabla de regiones');
      Buscar.Click;
    end

  else
  begin

Modulo.ESTADOS.SQL.Text:='Delete from Estados where No_estado=:PNo_estado';
Modulo.ESTADOS.ParamByName('PNo_estado').AsInteger:=StrToInt(No_estado.Text);
Modulo.ESTADOS.ExecSQL;
showmessage('Registro eliminado con exito');
Limpiar.Click;
Buscar.Click;
end ;
         end;
end;

procedure Tf_estados.GuardarClick(Sender: TObject);
begin
Modulo.ESTADOS.sql.text:='insert into Estados values(:No_estado,:estado);';
Modulo.ESTADOS.paramByName('no_estado').AsInteger:=StrToInt(No_estado.Text);
Modulo.ESTADOS.paramByName('estado').AsString:=estado.Text;
Modulo.ESTADOS.ExecSQL;
showmessage('Registro ingresado con exito');
Limpiar.Click;
Buscar.Click;
end;

procedure Tf_estados.LimpiarClick(Sender: TObject);
begin
No_estado.Enabled:=True;
No_estado.Clear;
Estado.Text:='---Seleccione un estado---';
No_estado.SetFocus;

Guardar.Enabled:=true;
Actualizar.Enabled:=false;
Eliminar.Enabled:=false;
end;

procedure Tf_estados.OneCellClick(Column: TColumn);
begin
No_estado.Enabled:=false;
No_estado.Text:=IntToStr(Modulo.ESTADOS.FieldByName('No_estado').asInteger);
Estado.Text:=Modulo.ESTADOS.FieldByName('Estado').AsString;

end;

procedure Tf_estados.Regiones1Click(Sender: TObject);
begin
f_regiones.show;
f_estados.Close;
end;

procedure Tf_estados.SalirClick(Sender: TObject);
begin
f_principal.show;
f_estados.close;
end;

end.
