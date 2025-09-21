unit Empleados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls;

type
  Tf_empleados = class(TForm)
    Guardar: TSpeedButton;
    Buscar: TSpeedButton;
    Actualizar: TSpeedButton;
    Limpiar: TSpeedButton;
    Eliminar: TSpeedButton;
    Salir: TSpeedButton;
    GroupBox1: TGroupBox;
    Clave_e: TEdit;
    Nombre_e: TEdit;
    Apaterno_e: TEdit;
    Amaterno_e: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Correo_e: TEdit;
    Tipo_e: TComboBox;
    Direccion_e: TMemo;
    Telefono_e: TEdit;
    Codpost_e: TEdit;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    procedure GuardarClick(Sender: TObject);
    procedure EliminarClick(Sender: TObject);
    procedure DBGrid2CellClick(Column: TColumn);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure BuscarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  f_empleados: Tf_empleados;

implementation

{$R *.dfm}

uses Modulos;

procedure Tf_empleados.BuscarClick(Sender: TObject);
begin
 Modulo.Empleados_f1.Close;
Modulo.Empleados_f1.SQL.Text:='Select * from V_reg';
Modulo.Empleados_f1.Open;
if Modulo.Empleados_f1.RecordCount<>0 then
begin
  Actualizar.Enabled:=true;
  Eliminar.Enabled:=true;
  Guardar.Enabled:=false;

end;
end;

procedure Tf_empleados.DBGrid1CellClick(Column: TColumn);
begin
Clave_e.Enabled:=false;
Clave_e.Text:=IntToStr(Modulo.Empleados_f1.FieldByName('Clave_e').asInteger);
Nombre_e.Text:=Modulo.Empleados_f1.FieldByName('Nombre_e').AsString;
Apaterno_e.Text:=Modulo.Empleados_f1.FieldByName('Apaterno_e').AsString;
Amaterno_e.Text:=Modulo.Empleados_f1.FieldByName('Amaterno_e').AsString;
end;

procedure Tf_empleados.DBGrid2CellClick(Column: TColumn);
begin
Clave_e.Enabled:=false;
Clave_e.Text:=IntToStr(Modulo.Empleados_f2.FieldByName('Clave_e').asInteger);
Direccion_e.Text:=Modulo.Empleados_f2.FieldByName('Direccion_e_e').AsString;
Telefono_e.Text:=IntToStr(Modulo.Empleados_f2.FieldByName('Telefono_e').asInteger);
Codpost_e.Text:=IntToStr(Modulo.Empleados_f2.FieldByName('Codpost_e').AsInteger);
tipo_e.Text:=Modulo.Empleados_f2.FieldByName('tipo_e').AsString;
correo_e.Text:=Modulo.Empleados_f2.FieldByName('correo_e').AsString;
end;

procedure Tf_empleados.EliminarClick(Sender: TObject);
begin
if messageDlg('¿Realmente desea eliminar el Registro?', mtConfirmation, mbYesNoCancel,0)=mrYes then
begin;
Modulo.Empleados_f1.SQL.Text:='Delete from Empleados_f1 where Clave_e=:PClave_e';
Modulo.Empleados_f1.ParamByName('PClave_e').AsInteger:=StrToInt(clave_e.Text);

Modulo.Empleados_f2.SQL.Text:='Delete from Empleados_f2 where Clave_e=:PClave_e';
Modulo.Empleados_f2.ParamByName('PClave_e').AsInteger:=StrToInt(clave_e.Text);

Modulo.Empleados_f2.ExecSQL;
Modulo.Empleados_f1.ExecSQL;
showmessage('Registro eliminado con exito');

end;
end;

procedure Tf_empleados.GuardarClick(Sender: TObject);
begin
  Modulo.Empleados_f1.sql.text :=
    'insert into Empleados_f1 values(:Pclave_e,:Pnombre_e,:Papaterno_e,:Pamaterno_e);';
  Modulo.Empleados_f1.paramByName('Pclave_e').AsInteger :=
    StrToInt(Clave_e.text);
  Modulo.Empleados_f1.paramByName('Pnombre_e').AsString := Nombre_e.text;
  Modulo.Empleados_f1.paramByName('Papaterno_e').AsString := Apaterno_e.text;
  Modulo.Empleados_f1.paramByName('Pamaterno_e').AsString := Amaterno_e.text;

  Modulo.Empleados_f2.sql.text :=
    'insert into Empleados_f2 values(:Pclave_e,:PDireccion_e,:Ptelefono_e,:Pcodpost_e,:Ptipo_e,:Pcorreo_e);';
   Modulo.Empleados_f2.paramByName('Pclave_e').AsInteger :=
    StrToInt(Clave_e.text);
  Modulo.Empleados_f2.paramByName('PDireccion_e').AsString := Direccion_e.text;
  Modulo.Empleados_f2.paramByName('Ptelefono_e').AsInteger :=
    StrToInt(Telefono_e.text);
  Modulo.Empleados_f2.paramByName('Pcodpost_e').AsInteger :=
    StrToInt(Codpost_e.text);
  Modulo.Empleados_f2.paramByName('Ptipo_e').AsString := Tipo_e.text;
  Modulo.Empleados_f2.paramByName('Pcorreo_e').AsString := Correo_e.text;

  Modulo.Empleados_f1.ExecSQL;
  Modulo.Empleados_f2.ExecSQL;
  showmessage('Registro ingresado con exito');

end;

end.
