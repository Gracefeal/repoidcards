unit Modulos;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Bde.DBTables;

type
  TModulo = class(TDataModule)
    INE_f1: TDatabase;
    INE_f2: TDatabase;
    Estados: TQuery;
    DS_ESTADOS: TDataSource;
    Regiones: TQuery;
    DS_REGIONES: TDataSource;
    Vista: TQuery;
    Empleados_f2: TQuery;
    Empleados_f1: TQuery;
    DS_EMPLEADOS_F1: TDataSource;
    DS_EMPLEADOS_F2: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Modulo: TModulo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
