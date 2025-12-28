object MainForm: TMainForm
  Left = 0
  Top = 0
  ClientHeight = 1187
  ClientWidth = 1125
  Caption = 'MainForm'
  OnShow = UniFormShow
  BorderStyle = bsNone
  WindowState = wsMaximized
  OldCreateOrder = False
  MonitoredKeys.Keys = <>
  TextHeight = 15
  object UniPanel1: TUniPanel
    AlignWithMargins = True
    Left = 200
    Top = 3
    Width = 725
    Height = 1181
    Hint = ''
    Margins.Left = 200
    Margins.Right = 200
    Align = alClient
    TabOrder = 0
    BorderStyle = ubsNone
    Caption = ''
    object SorularScrollBox: TUniScrollBox
      Left = 0
      Top = 154
      Width = 725
      Height = 730
      Hint = ''
      Align = alClient
      TabOrder = 1
      ScrollDirection = sdVertical
    end
    object UniPanel2: TUniPanel
      AlignWithMargins = True
      Left = 3
      Top = 913
      Width = 719
      Height = 265
      Hint = ''
      Align = alBottom
      TabOrder = 2
      BorderStyle = ubsNone
      Caption = ''
      object UniLabel1: TUniLabel
        AlignWithMargins = True
        Left = 10
        Top = 3
        Width = 706
        Height = 24
        Hint = ''
        Margins.Left = 10
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<input type="text" placeholder="Soru" name="text" id="soruInput"' +
          ' class="soruCevapInput">'
        Align = alTop
        ClientEvents.ExtEvents.Strings = (
          
            'afterrender=function afterrender(sender, eOpts)'#13#10'{'#13#10'    setTimeo' +
            'ut(function () {'#13#10'        var el = document.getElementById('#39'soru' +
            'Input'#39');'#13#10#13#10'        if (el) {'#13#10'            el.addEventListener('#39 +
            'keyup'#39', function () {'#13#10'                ajaxRequest(sender, '#39'inpu' +
            'tChanged'#39', ['#39'value='#39' + encodeURIComponent(this.value)]);'#13#10'      ' +
            '      });'#13#10#13#10'        } else {'#13#10'            console.log("Input bu' +
            'lunamad'#305'! ID yanl'#305#351' olabilir.");'#13#10'        }'#13#10#13#10'    }, 100);'#13#10'}')
        TabOrder = 1
        OnAjaxEvent = UniLabel1AjaxEvent
      end
      object UniLabel2: TUniLabel
        AlignWithMargins = True
        Left = 10
        Top = 70
        Width = 706
        Height = 24
        Hint = ''
        Margins.Left = 10
        Margins.Top = 40
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<input type="text" placeholder="Cevap" name="text" id="cevapInpu' +
          't" class="soruCevapInput">'
        Align = alTop
        ClientEvents.ExtEvents.Strings = (
          
            'afterrender=function afterrender(sender, eOpts)'#13#10'{'#13#10'      setTim' +
            'eout(function () {'#13#10'        var el = document.getElementById('#39'ce' +
            'vapInput'#39');'#13#10#13#10'        if (el) {'#13#10'            el.addEventListene' +
            'r('#39'keyup'#39', function () {'#13#10'                ajaxRequest(sender, '#39'i' +
            'nputChanged'#39', ['#39'value='#39' + encodeURIComponent(this.value)]);'#13#10'   ' +
            '         });'#13#10#13#10'        } else {'#13#10'            console.log("Input' +
            ' bulunamad'#305'! ID yanl'#305#351' olabilir.");'#13#10'        }'#13#10#13#10'    }, 100);'#13#10 +
            '}')
        TabOrder = 2
        OnAjaxEvent = UniLabel2AjaxEvent
      end
      object UniLabel6: TUniLabel
        AlignWithMargins = True
        Left = 3
        Top = 215
        Width = 713
        Height = 50
        Hint = ''
        Margins.Top = 5
        Alignment = taCenter
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<button class="soruEkleButton"><div><span>Yar'#305#351'may'#305' Ba'#351'lat</span' +
          '></div></button>'
        Align = alTop
        ClientEvents.ExtEvents.Strings = (
          
            'afterrender=function afterrender(sender, eOpts)'#13#10'{'#13#10'      setTim' +
            'eout(function () {'#13#10'        var el = document.getElementById('#39'ce' +
            'vapInput'#39');'#13#10#13#10'        if (el) {'#13#10'            el.addEventListene' +
            'r('#39'keyup'#39', function () {'#13#10'                ajaxRequest(sender, '#39'i' +
            'nputChanged'#39', ['#39'value='#39' + encodeURIComponent(this.value)]);'#13#10'   ' +
            '         });'#13#10#13#10'        } else {'#13#10'            console.log("Input' +
            ' bulunamad'#305'! ID yanl'#305#351' olabilir.");'#13#10'        }'#13#10#13#10'    }, 100);'#13#10 +
            '}')
        TabOrder = 3
        OnClick = UniLabel6Click
        OnAjaxEvent = UniLabel2AjaxEvent
      end
      object UniLabel3: TUniLabel
        AlignWithMargins = True
        Left = 3
        Top = 157
        Width = 713
        Height = 50
        Hint = ''
        Margins.Top = 60
        Alignment = taCenter
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<button class="soruEkleButton"><div><span>Soru Ekle</span></div>' +
          '</button>'
        Align = alTop
        ClientEvents.ExtEvents.Strings = (
          
            'afterrender=function afterrender(sender, eOpts)'#13#10'{'#13#10'      setTim' +
            'eout(function () {'#13#10'        var el = document.getElementById('#39'ce' +
            'vapInput'#39');'#13#10#13#10'        if (el) {'#13#10'            el.addEventListene' +
            'r('#39'keyup'#39', function () {'#13#10'                ajaxRequest(sender, '#39'i' +
            'nputChanged'#39', ['#39'value='#39' + encodeURIComponent(this.value)]);'#13#10'   ' +
            '         });'#13#10#13#10'        } else {'#13#10'            console.log("Input' +
            ' bulunamad'#305'! ID yanl'#305#351' olabilir.");'#13#10'        }'#13#10#13#10'    }, 100);'#13#10 +
            '}')
        TabOrder = 4
        OnClick = UniLabel3Click
        OnAjaxEvent = UniLabel2AjaxEvent
      end
    end
    object UniLabel4: TUniLabel
      AlignWithMargins = True
      Left = 3
      Top = 131
      Width = 719
      Height = 20
      Hint = ''
      ParentShowHint = False
      Alignment = taCenter
      TextConversion = txtHTML
      AutoSize = False
      Caption = 
        '<div style="width: 90%;height: 3px;background: black; margin: 0 ' +
        'auto;"></div>'
      Align = alTop
      TabOrder = 3
    end
    object UniLabel5: TUniLabel
      AlignWithMargins = True
      Left = 3
      Top = 887
      Width = 719
      Height = 20
      Hint = ''
      ParentShowHint = False
      Alignment = taCenter
      TextConversion = txtHTML
      AutoSize = False
      Caption = 
        '<div style="width: 90%;height: 2px;background: black; margin: 0 ' +
        'auto;"></div>'
      Align = alBottom
      TabOrder = 4
    end
    object UniHTMLFrame1: TUniHTMLFrame
      Left = 0
      Top = 0
      Width = 725
      Height = 128
      Hint = ''
      HTML.Strings = (
        '<img '
        '  src="https://hasup.net/uni/lexio/logo.png"'
        '  style="'
        '    max-width:100%;'
        '    height:120px;'
        '    object-fit:contain;'
        '    display:block;'
        '    margin:auto;'
        '  ">')
      Align = alTop
    end
  end
  object sorularListesi: TUniListBox
    Left = 8
    Top = 216
    Width = 89
    Height = 177
    Hint = ''
    Visible = False
    TabOrder = 1
  end
  object cevaplarListesi: TUniListBox
    Left = 103
    Top = 216
    Width = 89
    Height = 177
    Hint = ''
    Visible = False
    TabOrder = 2
  end
  object puanlarListesi: TUniListBox
    Left = 8
    Top = 399
    Width = 89
    Height = 177
    Hint = ''
    Visible = False
    TabOrder = 3
  end
end
