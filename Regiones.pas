unit Regiones;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.Buttons;

type
  Tf_regiones = class(TForm)
    Guardar: TSpeedButton;
    Buscar: TSpeedButton;
    Actualizar: TSpeedButton;
    Limpiar: TSpeedButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    No_reg: TEdit;
    Estado: TComboBox;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    Label3: TLabel;
    Region: TEdit;
    Eliminar: TSpeedButton;
    Salir: TSpeedButton;
    No_estado: TLabel;
    procedure SalirClick(Sender: TObject);
    procedure GuardarClick(Sender: TObject);
    procedure OneCellClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure EstadoSelect(Sender: TObject);
    procedure BuscarClick(Sender: TObject);
    procedure ActualizarClick(Sender: TObject);
    procedure LimpiarClick(Sender: TObject);
    procedure EliminarClick(Sender: TObject);
    procedure no_regKeyPress(Sender: TObject; var Key: Char);
    procedure RegionKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  f_regiones: Tf_regiones;

implementation

{$R *.dfm}

uses Principal, Modulos;

procedure Tf_regiones.ActualizarClick(Sender: TObject);
begin
Modulo.Regiones.SQL.Text:='Update Region set region=:Pregion , no_estado=:Pno_estado where no_reg=:Pno_reg;';
Modulo.Regiones.ParamByName('Pregion').AsString:=region.Text;
Modulo.Regiones.ParamByName('Pno_reg').AsInteger:=StrToInt(no_reg.Text);
Modulo.Regiones.ParamByName('Pno_estado').AsInteger:=StrToInt(no_estado.caption);


Modulo.Regiones.ExecSQL;
showmessage('Registro Actualizado');
Limpiar.Click;
Buscar.Click;
end;

procedure Tf_regiones.BuscarClick(Sender: TObject);
begin
Modulo.Regiones.Close;
Modulo.Regiones.SQL.Text:='Select * from V_reg';
Modulo.Regiones.Open;
if Modulo.Regiones.RecordCount<>0 then
begin
  Actualizar.Enabled:=true;
  Eliminar.Enabled:=true;
  Guardar.Enabled:=false;

end;
end;

procedure Tf_regiones.EliminarClick(Sender: TObject);
begin
if messageDlg('¿Realmente desea eliminar el Registro?', mtConfirmation, mbYesNoCancel,0)=mrYes then
begin;
Modulo.ESTADOS.SQL.Text:='Delete from Region where No_reg=:PNo_reg';
Modulo.ESTADOS.ParamByName('PNo_reg').AsInteger:=StrToInt(No_reg.Text);
Modulo.ESTADOS.ExecSQL;
showmessage('Registro eliminado con exito');
Limpiar.Click;
Buscar.Click;
end;
end;

procedure Tf_regiones.EstadoSelect(Sender: TObject);
begin
Modulo.Estados.Close;
Modulo.Estados.SQL.Text:='Select * from Estados where estado like'+ QuotedStr(estado.Text);
Modulo.Estados.Open;
if Modulo.Estados.RecordCount<>0 then
no_estado.Caption:=Modulo.Estados.Fields[0].Text;
end;

procedure Tf_regiones.FormCreate(Sender: TObject);
begin
Modulo.Estados.Close;
Modulo.Regiones.Close;
Modulo.Estados.SQL.Text:='Select * from Estados';
Modulo.Regiones.SQL.Text:='Select * from V_reg';
Modulo.Estados.Open;
  Modulo.Regiones.Open;
while not Modulo.Estados.Eof do
begin
  estado.Items.Add(Modulo.Estados.Fields[1].Text);
  Modulo.Estados.Next;
end;

end;

procedure Tf_regiones.GuardarClick(Sender: TObject);
begin
Modulo.REGIONES.sql.text:='insert into Region values(:no_reg,:region,:estado);';
Modulo.REGIONES.paramByName('no_reg').AsInteger:=StrToInt(No_reg.Text);
Modulo.REGIONES.paramByName('region').AsString:=Region.Text;
Modulo.REGIONES.paramByName('estado').AsInteger:=StrToInt(No_estado.Caption);
Modulo.REGIONES.ExecSQL;
showmessage('Registro ingresado con exito');
Limpiar.Click;
Buscar.Click;
end;

procedure Tf_regiones.LimpiarClick(Sender: TObject);
begin
No_reg.Enabled:=True;
No_reg.Clear;
Region.Clear;
Estado.Text:='---Seleccione un estado---';
No_reg.SetFocus;

Guardar.Enabled:=true;
Actualizar.Enabled:=false;
Eliminar.Enabled:=false;
end;

procedure Tf_regiones.OneCellClick(Column: TColumn);
begin
No_reg.Enabled:=false;
No_reg.Text:=IntToStr(Modulo.REGIONES.FieldByName('No_reg').asInteger);
Region.Text:=Modulo.REGIONES.FieldByName('Region').AsString;
Estado.Text:=Modulo.REGIONES.FieldByName('Estado').AsString;
No_estado.Caption:=IntToStr(Modulo.REGIONES.FieldByName('No_estado').AsInteger);

end;

procedure Tf_regiones.RegionKeyPress(Sender: TObject; var Key: Char);
begin
if not (key in ['A'..'Z','Ñ','a'..'z','ñ',#32,#8,#13]) then
key:=#0;

if (key=#13) then
 region.SetFocus;

end;

procedure Tf_regiones.no_regKeyPress(Sender: TObject; var Key: Char);
begin
if not (key in ['0'..'9',#8,#13]) then
 key:=#0;

 if (key=#13) then
 region.SetFocus;

end;

procedure Tf_regiones.SalirClick(Sender: TObject);
begin
f_principal.show;
f_regiones.close;

end;

end.
