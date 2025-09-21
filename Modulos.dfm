object Modulo: TModulo
  OldCreateOrder = False
  Height = 401
  Width = 468
  object INE_f1: TDatabase
    AliasName = 'INE_MYSQL'
    DatabaseName = 'INE_f1'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 32
    Top = 24
  end
  object INE_f2: TDatabase
    AliasName = 'INE_SERVER'
    DatabaseName = 'INE_f2'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 408
    Top = 16
  end
  object Estados: TQuery
    DatabaseName = 'INE_f1'
    Left = 32
    Top = 96
  end
  object DS_ESTADOS: TDataSource
    DataSet = Estados
    Left = 32
    Top = 168
  end
  object Regiones: TQuery
    DatabaseName = 'INE_f1'
    Left = 80
    Top = 96
  end
  object DS_REGIONES: TDataSource
    DataSet = Regiones
    Left = 104
    Top = 168
  end
  object Vista: TQuery
    DatabaseName = 'INE_f1'
    Left = 24
    Top = 256
  end
  object Empleados_f2: TQuery
    DatabaseName = 'INE_f2'
    Left = 408
    Top = 96
  end
  object Empleados_f1: TQuery
    DatabaseName = 'INE_f1'
    Left = 128
    Top = 96
  end
  object DS_EMPLEADOS_F1: TDataSource
    DataSet = Empleados_f1
    Left = 200
    Top = 168
  end
  object DS_EMPLEADOS_F2: TDataSource
    DataSet = Empleados_f2
    Left = 408
    Top = 168
  end
end
