object FrmMain: TFrmMain
  Left = 0
  Top = 0
  Caption = 'FrmMain'
  ClientHeight = 471
  ClientWidth = 257
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  DesignSize = (
    257
    471)
  TextHeight = 15
  object Edt1: TEdit
    Left = 56
    Top = 71
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object BtnExercice1: TButton
    Left = 72
    Top = 40
    Width = 75
    Height = 25
    Caption = 'Exercice 1'
    TabOrder = 1
    OnClick = BtnExercice1Click
  end
  object Edt2: TEdit
    Left = 56
    Top = 131
    Width = 121
    Height = 23
    TabOrder = 2
  end
  object BtnExercice2: TButton
    Left = 72
    Top = 100
    Width = 75
    Height = 25
    Caption = 'Exercice 2'
    TabOrder = 3
    OnClick = BtnExercice2Click
  end
  object ChkTests: TCheckBox
    Left = 8
    Top = 8
    Width = 97
    Height = 17
    Caption = 'Fichier tests'
    Checked = True
    State = cbChecked
    TabOrder = 4
  end
  object MmoLogs: TMemo
    Left = 8
    Top = 160
    Width = 241
    Height = 303
    Anchors = [akLeft, akTop, akRight, akBottom]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 5
    ExplicitWidth = 231
    ExplicitHeight = 271
  end
  object MtDistances: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 200
    Top = 32
    object MtDistancesPoint1: TIntegerField
      FieldName = 'Point1'
    end
    object MtDistancesPoint2: TIntegerField
      FieldName = 'Point2'
    end
    object MtDistancesDistance: TFloatField
      FieldName = 'Distance'
    end
  end
end
