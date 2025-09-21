object f_login: Tf_login
  Left = 0
  Top = 0
  Caption = 'Login'
  ClientHeight = 408
  ClientWidth = 447
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 32
    Top = 24
    Width = 369
    Height = 161
    Caption = 'Ingresa los datos para iniciar sesion:'
    Color = clActiveCaption
    ParentBackground = False
    ParentColor = False
    TabOrder = 0
    object Label1: TLabel
      Left = 48
      Top = 48
      Width = 91
      Height = 13
      Caption = 'Clave de empleado'
    end
    object Tipo: TLabel
      Left = 48
      Top = 80
      Width = 88
      Height = 13
      Caption = 'Tipo de empleado:'
    end
    object Clave_e: TMaskEdit
      Left = 145
      Top = 45
      Width = 121
      Height = 21
      PasswordChar = '*'
      TabOrder = 0
      Text = ''
    end
    object Tipo_e: TComboBox
      Left = 142
      Top = 72
      Width = 145
      Height = 21
      TabOrder = 1
      Text = '--Seleccione un tipo--'
      Items.Strings = (
        'ADMINISTRADOR'
        'COMUN'
        'GERENTE')
    end
  end
  object Panel1: TPanel
    Left = 32
    Top = 232
    Width = 369
    Height = 89
    BevelWidth = 9
    Caption = 'Panel1'
    Color = clActiveCaption
    ParentBackground = False
    TabOrder = 1
    object b_ingresar: TSpeedButton
      Left = 30
      Top = 16
      Width = 55
      Height = 49
      Caption = 'Ingresar'
      OnClick = b_ingresarClick
    end
    object SpeedButton2: TSpeedButton
      Left = 142
      Top = 16
      Width = 55
      Height = 49
    end
    object SpeedButton3: TSpeedButton
      Left = 272
      Top = 16
      Width = 55
      Height = 49
    end
  end
end
