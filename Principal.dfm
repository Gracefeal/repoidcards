object f_principal: Tf_principal
  Left = 0
  Top = 0
  Caption = 'Sistema de expedicion de ine'
  ClientHeight = 277
  ClientWidth = 465
  Color = clActiveCaption
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenu1: TMainMenu
    Left = 32
    Top = 24
    object Registrosdepersonas1: TMenuItem
      Caption = 'Re&gistros de personas'
      object Datosdepersonas1: TMenuItem
        Caption = '&Datos de personas'
      end
      object ramite1: TMenuItem
        Caption = '&Tramite'
      end
    end
    object Herramientas1: TMenuItem
      Caption = '&Herramientas'
      object Estados1: TMenuItem
        Caption = 'Es&tados'
        OnClick = Estados1Click
      end
      object Regiones1: TMenuItem
        Caption = '&Reg&iones'
        OnClick = Regiones1Click
      end
      object Registrodeempleados2: TMenuItem
        Caption = 'Regist&ro de empleados'
        OnClick = Registrodeempleados2Click
      end
      object Reporte1: TMenuItem
        Caption = '&Re&porte Bitacora'
      end
      object Respaldo1: TMenuItem
        Caption = 'R&espaldo'
      end
    end
    object Sa1: TMenuItem
      Caption = '&Salir'
      OnClick = Sa1Click
    end
  end
end
