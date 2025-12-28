object YARISMA_FORM: TYARISMA_FORM
  Left = 0
  Top = 0
  ClientHeight = 535
  ClientWidth = 1070
  Caption = 'YARISMA_FORM'
  OnShow = UniFormShow
  BorderStyle = bsNone
  WindowState = wsMaximized
  OldCreateOrder = False
  MonitoredKeys.Keys = <>
  OnDestroy = UniFormDestroy
  TextHeight = 15
  object UniPanel2: TUniPanel
    Left = 0
    Top = 455
    Width = 1070
    Height = 80
    Hint = ''
    Align = alBottom
    TabOrder = 0
    BorderStyle = ubsNone
    Caption = ''
    ExplicitLeft = 72
    ExplicitTop = 482
    object UniLabel2: TUniLabel
      AlignWithMargins = True
      Left = 3
      Top = 3
      Width = 160
      Height = 74
      Hint = ''
      TextConversion = txtHTML
      AutoSize = False
      Caption = 
        '<div class="timerBtn-wrapper"><button class="timerBtn-pushable" ' +
        'id="timerBtn"><span class="timerBtn-shadow"></span><span class="' +
        'timerBtn-edge"></span><span class="timerBtn-front" id="timerBtnT' +
        'ext">S'#252'reyi Ba'#351'lat</span></button></div>'
      Align = alLeft
      ClientEvents.ExtEvents.Strings = (
        
          'click=function(sender, eOpts) {'#13#10#13#10'    // GER'#199'EK BUTTON'#13#10'    var' +
          ' btn = document.getElementById("timerBtn");'#13#10'    if (!btn) retur' +
          'n;'#13#10#13#10'    if (!btn.dataset.running) {'#13#10'        btn.dataset.runni' +
          'ng = "false";'#13#10'    }'#13#10#13#10'    var running = (btn.dataset.running =' +
          '== "true");'#13#10'    var textEl = btn.querySelector(".timerBtn-front' +
          '");'#13#10#13#10'    if (!running) {'#13#10#13#10'        btn.dataset.running = "tru' +
          'e";'#13#10'        btn.classList.add("timerBtn-stop");'#13#10'        textEl' +
          '.innerHTML = "S'#252'reyi Durdur";'#13#10#13#10'        ajaxRequest(sender, '#39'ST' +
          'ART_TIMER'#39', []);'#13#10#13#10'    } else {'#13#10#13#10'        btn.dataset.running ' +
          '= "false";'#13#10'        btn.classList.remove("timerBtn-stop");'#13#10'    ' +
          '    textEl.innerHTML = "S'#252'reyi Ba'#351'lat";'#13#10#13#10'        ajaxRequest(s' +
          'ender, '#39'STOP_TIMER'#39', []);'#13#10'    }'#13#10'}'#13#10)
      TabOrder = 1
      OnClick = UniLabel2Click
      OnAjaxEvent = UniLabel2AjaxEvent
      ExplicitHeight = 71
    end
    object UniLabel3: TUniLabel
      AlignWithMargins = True
      Left = 169
      Top = 3
      Width = 160
      Height = 74
      Hint = ''
      TextConversion = txtHTML
      AutoSize = False
      Caption = 
        '<div class="harfAlBtn-pushable-wrapper"><button class="harfAlBtn' +
        '-pushable"><span class="harfAlBtn-shadow"></span><span class="ha' +
        'rfAlBtn-edge"></span><span class="harfAlBtn-front">Harf Al</span' +
        '></button></div>'
      Align = alLeft
      TabOrder = 2
      OnClick = UniLabel3Click
      ExplicitLeft = 308
      ExplicitTop = 20
      ExplicitHeight = 52
    end
    object UniLabel1: TUniLabel
      AlignWithMargins = True
      Left = 1024
      Top = 3
      Width = 43
      Height = 74
      Hint = ''
      TextConversion = txtHTML
      AutoSize = False
      Caption = 
        '<div class="exitBtn-pushable-wrapper"><button class="exitBtn-pus' +
        'hable"><span class="exitBtn-shadow"></span><span class="exitBtn-' +
        'edge"></span><span class="exitBtn-front"><i class="fa-solid fa-a' +
        'rrow-right-from-bracket"></i></span></button></div>'
      Align = alRight
      TabOrder = 3
      OnClick = UniLabel1Click
      ExplicitLeft = 912
      ExplicitTop = 11
      ExplicitHeight = 45
    end
    object UniLabel4: TUniLabel
      AlignWithMargins = True
      Left = 858
      Top = 3
      Width = 160
      Height = 74
      Hint = ''
      TextConversion = txtHTML
      AutoSize = False
      Caption = 
        '<div class="sonrakiSoruBtn-pushable-wrapper"><button class="sonr' +
        'akiSoruBtn-pushable"><span class="sonrakiSoruBtn-shadow"></span>' +
        '<span class="sonrakiSoruBtn-edge"></span><span class="sonrakiSor' +
        'uBtn-front">S'#305'radaki Soru</span></button></div>'
      Align = alRight
      TabOrder = 4
      OnClick = UniLabel4Click
      ExplicitLeft = 510
      ExplicitHeight = 72
    end
    object UniLabel9: TUniLabel
      AlignWithMargins = True
      Left = 335
      Top = 3
      Width = 160
      Height = 74
      Hint = ''
      TextConversion = txtHTML
      AutoSize = False
      Caption = 
        '<div class="harfAlBtn-pushable-wrapper"><button class="harfAlBtn' +
        '-pushable"><span class="harfAlBtn-shadow"></span><span class="ha' +
        'rfAlBtn-edge"></span><span class="harfAlBtn-front">Kelimeyi A'#231'</' +
        'span></button></div>'
      Align = alLeft
      TabOrder = 5
      OnClick = UniLabel9Click
      ExplicitLeft = 308
      ExplicitTop = 20
      ExplicitHeight = 52
    end
  end
  object UniPanel4: TUniPanel
    AlignWithMargins = True
    Left = 3
    Top = 173
    Width = 1064
    Height = 132
    Hint = ''
    Margins.Bottom = 150
    Align = alBottom
    TabOrder = 1
    BorderStyle = ubsNone
    Caption = ''
    ExplicitTop = 205
    object UniPanel1: TUniPanel
      Left = 808
      Top = 0
      Width = 256
      Height = 132
      Hint = ''
      Align = alRight
      TabOrder = 1
      BorderStyle = ubsNone
      Caption = ''
      ExplicitLeft = 576
      ExplicitTop = 64
      ExplicitHeight = 128
      object UniLabel5: TUniLabel
        Left = 1
        Top = 1
        Width = 254
        Height = 24
        Hint = ''
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<div class="sure-wrapper"><span class="sure-text">4:50</span></d' +
          'iv>'
        Align = alTop
        TabOrder = 1
      end
      object UniLabel6: TUniLabel
        AlignWithMargins = True
        Left = 4
        Top = 61
        Width = 248
        Height = 24
        Hint = ''
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<div class="sure-wrapper"><span class="sure-text">Puan: 0</span>' +
          '</div>'
        Align = alTop
        TabOrder = 2
        ExplicitLeft = 25
        ExplicitTop = 73
        ExplicitWidth = 254
      end
      object UniLabel7: TUniLabel
        AlignWithMargins = True
        Left = 4
        Top = 98
        Width = 248
        Height = 24
        Hint = ''
        Margins.Top = 10
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<div class="sure-wrapper"><span class="sure-text">Kasa: 0</span>' +
          '</div>'
        Align = alTop
        TabOrder = 3
        ExplicitLeft = 36
        ExplicitTop = 83
      end
      object UniLabel8: TUniLabel
        AlignWithMargins = True
        Left = 4
        Top = 35
        Width = 248
        Height = 20
        Hint = ''
        Margins.Top = 10
        ParentShowHint = False
        Alignment = taCenter
        TextConversion = txtHTML
        AutoSize = False
        Caption = 
          '<div style="width: 90%;height: 3px;background: black; margin: 0 ' +
          'auto;"></div>'
        Align = alTop
        TabOrder = 4
        ExplicitLeft = 36
        ExplicitTop = 11
      end
    end
    object UniPanel3: TUniPanel
      Left = 0
      Top = 0
      Width = 256
      Height = 132
      Hint = ''
      Align = alLeft
      TabOrder = 2
      BorderStyle = ubsNone
      Caption = ''
      ExplicitLeft = 512
      ExplicitTop = 64
      ExplicitHeight = 128
    end
  end
  object UniHTMLFrame1: TUniHTMLFrame
    Left = 0
    Top = 0
    Width = 1070
    Height = 144
    Hint = ''
    HTML.Strings = (
      '   '
      '    <div class="frame-center">'
      '      <div class="yarisma-sahne">'
      '        <div class="yarisma-kutu">'
      '          <span class="yarisma-cevabi">'
      '            L'#252'tfen '#39'S'#305'radaki Soru'#39' diyerek yar'#305#351'may'#305' ba'#351'lat'#305'n'#305'z.'
      '          </span>'
      '        </div>'
      '      </div>'
      '    </div>')
    Align = alClient
    ExplicitLeft = 216
    ExplicitTop = 120
    ExplicitWidth = 256
    ExplicitHeight = 128
  end
  object UniMemo1: TUniMemo
    Left = 840
    Top = 352
    Width = 97
    Height = 97
    Hint = ''
    Visible = False
    Lines.Strings = (
      '<style>'
      '.letter-box {'
      '    width: 90px;'
      '    height: 90px;'
      '    background: #f5f5f5;'
      '    border: 3px solid #222;'
      '    border-radius: 10px;'
      ''
      '    display: flex;'
      '    align-items: center;'
      '    justify-content: center;'
      ''
      '    font-family: Arial, Helvetica, sans-serif;'
      '    font-size: 48px;'
      '    font-weight: 900;'
      '    color: #111;'
      ''
      '    box-sizing: border-box;'
      '    user-select: none;'
      '}'
      '</style>'
      '<div class="letter-box" id="harf">')
    TabOrder = 3
  end
  object UniMemo2: TUniMemo
    Left = 943
    Top = 352
    Width = 113
    Height = 97
    Hint = ''
    Visible = False
    Lines.Strings = (
      '    <div class="frame-center">'
      '      <div class="yarisma-sahne">'
      '        <div class="yarisma-kutu">'
      '          <span class="yarisma-cevabi">')
    TabOrder = 4
  end
  object UniLabel10: TUniLabel
    AlignWithMargins = True
    Left = 3
    Top = 147
    Width = 1064
    Height = 20
    Hint = ''
    ParentShowHint = False
    Alignment = taCenter
    TextConversion = txtHTML
    AutoSize = False
    Caption = 
      '<div style="width: 90%;height: 3px;background: black; margin: 0 ' +
      'auto;"></div>'
    Align = alBottom
    TabOrder = 5
    ExplicitLeft = -2
  end
  object UniTimer1: TUniTimer
    ClientEvent.Strings = (
      'function(sender)'
      '{'
      ' '
      '}')
    OnTimer = UniTimer1Timer
    Left = 771
    Top = 181
  end
end
