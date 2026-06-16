object Form1: TForm1
  Left = 328
  Height = 676
  Top = 204
  Width = 955
  Caption = 'Form1'
  ClientHeight = 676
  ClientWidth = 955
  Color = clBtnHighlight
  OnCreate = FormCreate
  LCLVersion = '6.3'
  object Chart1: TChart
    Left = 92
    Height = 200
    Top = 32
    Width = 200
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
      end    
      item
        Alignment = calBottom
        Minors = <>
      end>
    BackColor = clBtnHighlight
    Extent.XMax = 1
    Extent.XMin = -1
    Extent.YMax = 1
    Extent.YMin = -1
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlue
    Title.Text.Strings = (
      'TAChart'
    )
    Color = clHighlightText
    object Chart1LineSeries2: TLineSeries
      LinePen.Color = clRed
      LinePen.Width = 3
      Pointer.Brush.Color = clRed
      Pointer.HorizSize = 5
      Pointer.Pen.Color = clRed
      Pointer.Pen.Width = 2
      Pointer.Style = psCross
      Pointer.VertSize = 5
      ShowPoints = True
    end
    object Chart1LineSeries3: TLineSeries
      LinePen.Color = clRed
      LinePen.Width = 3
      Pointer.Brush.Color = clRed
      Pointer.HorizSize = 5
      Pointer.Pen.Color = clRed
      Pointer.Pen.Width = 2
      Pointer.Style = psCross
      Pointer.VertSize = 5
      ShowPoints = True
    end
    object Chart1LineSeries4: TLineSeries
      Pointer.Brush.Color = clHighlight
      Pointer.HorizSize = 10
      Pointer.Style = psPoint
      Pointer.VertSize = 10
      ShowPoints = True
    end
    object Chart1LineSeries1: TLineSeries
      Pointer.Pen.Width = 3
    end
    object zero: TLineSeries
      LinePen.Style = psClear
      Pointer.Brush.Color = clMenuHighlight
      Pointer.HorizSize = 5
      Pointer.OverrideColor = [ocBrush, ocPen]
      Pointer.Style = psCircle
      Pointer.VertSize = 5
      ShowPoints = True
    end
  end
  object Chart2: TChart
    Left = 328
    Height = 112
    Top = 32
    Width = 304
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence [n]'
      end>
    BackColor = clHighlightText
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clHighlight
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Sinus Signal'
    )
    Title.Visible = True
    Color = clHighlightText
    object Chart2BSplineSeries1: TBSplineSeries
      Pointer.Visible = False
    end
  end
  object Chart3: TChart
    Left = 640
    Height = 112
    Top = 32
    Width = 292
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence [n]'
      end>
    BackColor = clHighlightText
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clHighlight
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'White Noise Signal'
    )
    Title.Visible = True
    Color = clHighlightText
    object Chart3LineSeries1: TLineSeries
    end
  end
  object Chart4: TChart
    Left = 328
    Height = 160
    Top = 144
    Width = 604
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence [n]'
      end>
    BackColor = clHighlightText
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clHighlight
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Input Signal'
    )
    Title.Visible = True
    Color = clHighlightText
    object Chart4BSplineSeries1: TBSplineSeries
      Pointer.Visible = False
    end
  end
  object GroupBox1: TGroupBox
    Left = 12
    Height = 184
    Top = 32
    Width = 67
    Caption = 'FILTER'
    ClientHeight = 164
    ClientWidth = 63
    TabOrder = 4
    object RadioButton1: TRadioButton
      Left = 12
      Height = 19
      Top = 8
      Width = 39
      Caption = 'LPF'
      OnChange = RadioButton1Change
      TabOrder = 0
    end
    object RadioButton2: TRadioButton
      Left = 12
      Height = 19
      Top = 48
      Width = 42
      Caption = 'HPF'
      OnChange = RadioButton2Change
      TabOrder = 1
    end
    object RadioButton3: TRadioButton
      Left = 12
      Height = 19
      Top = 88
      Width = 39
      Caption = 'BSF'
      OnChange = RadioButton3Change
      TabOrder = 2
    end
    object RadioButton4: TRadioButton
      Left = 13
      Height = 19
      Top = 128
      Width = 40
      Caption = 'BPF'
      OnChange = RadioButton4Change
      TabOrder = 3
    end
  end
  object GroupBox2: TGroupBox
    Left = 15
    Height = 56
    Top = 328
    Width = 280
    Caption = 'Signal 1'
    ClientHeight = 36
    ClientWidth = 276
    TabOrder = 5
    object Edit1: TEdit
      Left = 44
      Height = 23
      Top = 4
      Width = 80
      TabOrder = 0
      Text = '40'
    end
    object Edit3: TEdit
      Left = 192
      Height = 23
      Top = 4
      Width = 80
      TabOrder = 1
      Text = '1'
    end
    object Label3: TLabel
      Left = 16
      Height = 15
      Top = 8
      Width = 23
      Caption = 'Freq'
      ParentColor = False
    end
    object Label5: TLabel
      Left = 162
      Height = 15
      Top = 8
      Width = 26
      Caption = 'Amp'
      ParentColor = False
    end
  end
  object GroupBox3: TGroupBox
    Left = 16
    Height = 56
    Top = 384
    Width = 279
    Caption = 'Signal 2'
    ClientHeight = 36
    ClientWidth = 275
    TabOrder = 6
    object Edit4: TEdit
      Left = 192
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 0
      Text = '1'
    end
    object Edit2: TEdit
      Left = 44
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 1
      Text = '100'
    end
    object Label4: TLabel
      Left = 16
      Height = 15
      Top = 12
      Width = 23
      Caption = 'Freq'
      ParentColor = False
    end
    object Label8: TLabel
      Left = 160
      Height = 15
      Top = 12
      Width = 26
      Caption = 'Amp'
      ParentColor = False
    end
  end
  object GroupBox4: TGroupBox
    Left = 16
    Height = 60
    Top = 440
    Width = 279
    Caption = 'White Noise Signal'
    ClientHeight = 40
    ClientWidth = 275
    TabOrder = 7
    object Edit5: TEdit
      Left = 43
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 0
      Text = '1'
    end
    object Edit6: TEdit
      Left = 191
      Height = 23
      Top = 8
      Width = 80
      TabOrder = 1
      Text = '0,3'
    end
    object Label7: TLabel
      Left = 8
      Height = 15
      Top = 8
      Width = 30
      Caption = 'Mean'
      ParentColor = False
    end
    object Label6: TLabel
      Left = 144
      Height = 15
      Top = 8
      Width = 43
      Caption = 'Std. Dev'
      ParentColor = False
    end
  end
  object Edit7: TEdit
    Left = 60
    Height = 23
    Top = 512
    Width = 80
    TabOrder = 8
    Text = '1000'
  end
  object Label1: TLabel
    Left = 32
    Height = 20
    Top = 515
    Width = 15
    Caption = 'Fs'
    Font.CharSet = SHIFTJIS_CHARSET
    Font.Height = -16
    Font.Name = '@Adobe Fan Heiti Std B'
    Font.Pitch = fpVariable
    Font.Quality = fqDraft
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
  end
  object Button1: TButton
    Left = 159
    Height = 64
    Top = 504
    Width = 136
    Caption = 'SET'
    Color = clHighlight
    OnClick = Button1Click
    TabOrder = 9
  end
  object TrackBar1: TTrackBar
    Left = 92
    Height = 25
    Top = 240
    Width = 204
    Min = 1
    OnChange = TrackBar1Change
    Position = 1
    TabOrder = 10
  end
  object TrackBar2: TTrackBar
    Left = 92
    Height = 25
    Top = 288
    Width = 204
    Max = 180
    Min = 1
    OnChange = TrackBar2Change
    Position = 1
    TabOrder = 11
  end
  object Label2: TLabel
    Left = 44
    Height = 15
    Top = 240
    Width = 35
    Caption = 'Radius'
    ParentColor = False
  end
  object Label9: TLabel
    Left = 57
    Height = 15
    Top = 293
    Width = 22
    Caption = 'Teta'
    ParentColor = False
  end
  object Label10: TLabel
    Left = 192
    Height = 1
    Top = 264
    Width = 1
    ParentColor = False
  end
  object Label11: TLabel
    Left = 192
    Height = 1
    Top = 312
    Width = 1
    ParentColor = False
  end
  object Chart5: TChart
    Left = 328
    Height = 160
    Top = 304
    Width = 604
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Amplitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Sequence [n]'
      end>
    BackColor = clHighlightText
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clHighlight
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Output Signal'
    )
    Title.Visible = True
    Color = clHighlightText
    object Chart5BSplineSeries1: TBSplineSeries
      Pointer.Visible = False
    end
  end
  object Chart6: TChart
    Left = 328
    Height = 200
    Top = 464
    Width = 300
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Magnitudo'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Frequency (Hertz)'
      end>
    BackColor = clHighlightText
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clHighlight
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Magnitude Response'
    )
    Title.Visible = True
    Color = clHighlightText
    object Chart6BSplineSeries1: TBSplineSeries
      Pointer.Visible = False
    end
    object Chart6ConstantLine1: TConstantLine
      LineStyle = lsVertical
      Pen.Color = clRed
      Position = 0
    end
  end
  object Button2: TButton
    Left = 16
    Height = 58
    Top = 606
    Width = 280
    Caption = 'FILTER'
    Color = clHighlight
    OnClick = Button2Click
    TabOrder = 14
  end
  object Chart7: TChart
    Left = 640
    Height = 200
    Top = 464
    Width = 292
    AxisList = <    
      item
        Minors = <>
        Title.LabelFont.Orientation = 900
        Title.Visible = True
        Title.Caption = 'Magnitude (degree)'
      end    
      item
        Alignment = calBottom
        Minors = <>
        Title.Visible = True
        Title.Caption = 'Frequency (radians)'
      end>
    BackColor = clBtnHighlight
    Foot.Brush.Color = clBtnFace
    Foot.Font.Color = clBlue
    Title.Brush.Color = clBtnFace
    Title.Font.Color = clBlue
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Phase Response'
    )
    Title.Visible = True
    Color = clHighlightText
    object Chart7LineSeries1: TLineSeries
    end
  end
  object Label13: TLabel
    Left = 335
    Height = 22
    Top = 0
    Width = 297
    Caption = 'INFINITE IMPULSE RESPONSE'
    Font.CharSet = ANSI_CHARSET
    Font.Height = -19
    Font.Name = 'Futura XBlk BT'
    Font.Pitch = fpVariable
    Font.Quality = fqDraft
    ParentColor = False
    ParentFont = False
  end
  object Label12: TLabel
    Left = 32
    Height = 20
    Top = 548
    Width = 16
    Caption = 'Fc'
    Font.CharSet = SHIFTJIS_CHARSET
    Font.Height = -16
    Font.Name = '@Adobe Fan Heiti Std B'
    Font.Pitch = fpVariable
    Font.Quality = fqDraft
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
  end
  object Edit8: TEdit
    Left = 60
    Height = 23
    Top = 545
    Width = 80
    TabOrder = 16
  end
  object TrackBar3: TTrackBar
    Left = 60
    Height = 25
    Top = 576
    Width = 236
    Max = 180
    OnChange = TrackBar3Change
    Position = 0
    TabOrder = 17
  end
end
