unit YarismaForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, uniGUITypes, uniGUIAbstractClasses,
  uniGUIClasses, uniGUIForm, uniGUIBaseClasses, uniPanel, uniLabel,
  uniHTMLFrame,
  uniMemo, uniTimer, uniButton, System.Generics.Collections;

type
  TYARISMA_FORM = class(TUniForm)
    UniPanel2: TUniPanel;
    UniLabel2: TUniLabel;
    UniLabel3: TUniLabel;
    UniPanel4: TUniPanel;
    UniHTMLFrame1: TUniHTMLFrame;
    UniLabel1: TUniLabel;
    UniLabel4: TUniLabel;
    UniMemo1: TUniMemo;
    UniPanel1: TUniPanel;
    UniLabel5: TUniLabel;
    UniLabel6: TUniLabel;
    UniLabel7: TUniLabel;
    UniLabel8: TUniLabel;
    UniMemo2: TUniMemo;
    UniTimer1: TUniTimer;
    UniLabel9: TUniLabel;
    UniLabel10: TUniLabel;
    UniPanel3: TUniPanel;
    procedure UniLabel1Click(Sender: TObject);
    procedure UniLabel2AjaxEvent(Sender: TComponent; EventName: string;
      Params: TUniStrings);
    procedure UniLabel4Click(Sender: TObject);
    procedure UniFormShow(Sender: TObject);
    procedure UniTimer1Timer(Sender: TObject);
    procedure UniLabel2Click(Sender: TObject);
    procedure UniLabel3Click(Sender: TObject);
    procedure UniFormDestroy(Sender: TObject);
    procedure UniLabel9Click(Sender: TObject);
  private
    { Private declarations }
    RemainingSeconds: Integer;
    TimerRunning: Boolean;
    procedure UpdateTimeLabel;
    procedure sureButonDurdur;
    procedure sureButonBaslat;
    procedure harfKutulariniOlustur(Yazı: String);
    procedure harfKutulariniSil;
    procedure puaniYazdir;
    procedure kasayiYazdir;
  public
    { Public declarations }
    mevcutSoruIndex, mevcutPuan, mevcutKasa: Integer;
    mevcutKelime: String;
    KullanilanIndexler: TList<Integer>;
  end;

function YARISMA_FORM: TYARISMA_FORM;

implementation

{$R *.dfm}

uses
  MainModule, uniGUIApplication, Main;

function YARISMA_FORM: TYARISMA_FORM;
begin
  Result := TYARISMA_FORM(UniMainModule.GetFormInstance(TYARISMA_FORM));
end;

procedure TYARISMA_FORM.harfKutulariniOlustur(Yazı: String);
var
  HarfKutu: TUniHTMLFrame;
  I, adet: Integer;
begin
  adet := Yazı.Length;
  mevcutKelime := Yazı;
  for I := 1 to adet do
  begin
    HarfKutu := TUniHTMLFrame.Create(Self);
    HarfKutu.Parent := UniPanel4;
    HarfKutu.Align := alLeft;
    HarfKutu.AlignWithMargins := True;
    HarfKutu.Margins.Top := 21;
    HarfKutu.Margins.Bottom := 21;
    HarfKutu.HTML.Text := UniMemo1.Text + '' + '</div>';
    HarfKutu.Width := 90;
    HarfKutu.Left := (I * 120) + 120;
    HarfKutu.Name := 'HarfKutusu' + I.ToString;
  end;
end;

procedure TYARISMA_FORM.harfKutulariniSil;
var
  I: Integer;
  C: TComponent;
begin
  for I := ComponentCount - 1 downto 0 do
  begin
    C := Components[I];

    if (C is TUniHTMLFrame) and (Pos('HarfKutusu', C.Name) = 1) then
    begin
      C.Free;
    end;
  end;
end;

procedure TYARISMA_FORM.UniFormDestroy(Sender: TObject);
begin
  KullanilanIndexler.Free;
end;

procedure TYARISMA_FORM.UniFormShow(Sender: TObject);
begin
  mevcutSoruIndex := -1; // boş

  RemainingSeconds := (4 * 60) + 30; // 4:50
  TimerRunning := False;

  UniTimer1.Interval := 1000; // 1 saniye
  UniTimer1.Enabled := False;

  UpdateTimeLabel;
  Randomize;
  KullanilanIndexler := TList<Integer>.Create;

  mevcutKasa := 0;

end;

procedure TYARISMA_FORM.UniLabel1Click(Sender: TObject);
begin
  YARISMA_FORM.Close;
end;

procedure TYARISMA_FORM.UniLabel2AjaxEvent(Sender: TComponent;
  EventName: string; Params: TUniStrings);
begin
  if EventName = 'START_TIMER' then
  begin
  end;

  if EventName = 'STOP_TIMER' then
  begin
  end;

end;

procedure TYARISMA_FORM.UniLabel2Click(Sender: TObject);
begin
  TimerRunning := not TimerRunning;
  UniTimer1.Enabled := TimerRunning;
end;

procedure TYARISMA_FORM.UniLabel3Click(Sender: TObject);
var
  Harf: TUniHTMLFrame;
  secilenHarfIndex: Integer;
  Deneme: Integer;
begin
  if KullanilanIndexler.Count >= mevcutKelime.Length then
    Exit;

  Deneme := 0;

  repeat
    secilenHarfIndex := Random(mevcutKelime.Length) + 1;
    Inc(Deneme);

    if Deneme > 100 then
      Exit;

  until not KullanilanIndexler.Contains(secilenHarfIndex);

  Harf := TUniHTMLFrame(FindComponent('HarfKutusu' +
    secilenHarfIndex.ToString));

  if Assigned(Harf) then
  begin
    Harf.HTML.Text := UniMemo1.Text + mevcutKelime[secilenHarfIndex] + '</div>';
    KullanilanIndexler.Add(secilenHarfIndex);

    mevcutPuan := mevcutPuan - 100;
    puaniYazdir;
  end;

end;

procedure TYARISMA_FORM.UniLabel4Click(Sender: TObject);
begin
  mevcutSoruIndex := mevcutSoruIndex + 1;
  if mevcutSoruIndex > MainForm.sorularListesi.Items.Count - 1 then
  begin
    mevcutKasa := mevcutKasa + mevcutPuan;
    MainForm.ShowSwal('Teşekkürler',
      'Yarışmamız bitti, katıldığınız için teşekkürler! <br>Yarışmayı <b>' +
      mevcutKasa.ToString + '</b> puanla bitirdiniz!', 'info');

    UniSession.AddJS('var canv = document.getElementById("confettiCanvas");' +
      'if (!canv) {' + '  canv = document.createElement("canvas");' +
      '  canv.id = "confettiCanvas";' + '  canv.style.position = "fixed";' +
      '  canv.style.top = "0";' + '  canv.style.left = "0";' +
      '  canv.style.width = "100%";' + '  canv.style.height = "100%";' +
      '  canv.style.zIndex = "999999";' + '  canv.style.pointerEvents = "none";'
      + '  document.body.appendChild(canv);' +
      '  window.myConfetti = confetti.create(canv, { resize: true, useWorker: false });'
      + '}' +

      'canv.style.zIndex = "999999";' +

      'window.myConfetti({' + '  particleCount: 1000,' + '  spread: 150,' +
      '  origin: { y: 0.6 }' + '});');

    YARISMA_FORM.Close;
  end
  else
  begin
    UniHTMLFrame1.HTML.Text := UniMemo2.Text + MainForm.sorularListesi.Items
      [mevcutSoruIndex] + '</span></div></div></div>'; // soruyu yazdır.

    // ---HARF KUTULARINI OLUŞTUR--
    harfKutulariniSil;
    KullanilanIndexler.Clear;
    harfKutulariniOlustur(MainForm.cevaplarListesi.Items[mevcutSoruIndex]);
    // ----------------------------
    mevcutKasa := mevcutKasa + mevcutPuan;
    kasayiYazdir;

    mevcutPuan := MainForm.puanlarListesi.Items[mevcutSoruIndex].ToInteger;
    puaniYazdir;

  end;

  if not TimerRunning then
  begin
    UniLabel2Click(Self);
  end;

  sureButonDurdur;

end;

procedure TYARISMA_FORM.kasayiYazdir;
begin
  UniLabel7.Caption := '<div class="sure-wrapper"><span class="sure-text">' +
    'Kasa: ' + mevcutKasa.ToString + '</span></div>';
end;

procedure TYARISMA_FORM.puaniYazdir;
begin
  UniLabel6.Caption := '<div class="sure-wrapper"><span class="sure-text">' +
    'Puan: ' + mevcutPuan.ToString + '</span></div>';
end;

procedure TYARISMA_FORM.UniLabel9Click(Sender: TObject);
var
  Harf: TUniHTMLFrame;
  secilenHarfIndex: Integer;
  Deneme: Integer;
  I: Integer;
begin
  for I := 0 to 10 do
  begin
    if KullanilanIndexler.Count >= mevcutKelime.Length then
      Exit;

    Deneme := 0;

    repeat
      secilenHarfIndex := Random(mevcutKelime.Length) + 1;
      Inc(Deneme);

      if Deneme > 100 then
        Exit;

    until not KullanilanIndexler.Contains(secilenHarfIndex);

    Harf := TUniHTMLFrame
      (FindComponent('HarfKutusu' + secilenHarfIndex.ToString));

    if Assigned(Harf) then
    begin
      Harf.HTML.Text := UniMemo1.Text + mevcutKelime[secilenHarfIndex]
        + '</div>';
      KullanilanIndexler.Add(secilenHarfIndex);
    end;
  end;

end;

procedure TYARISMA_FORM.sureButonDurdur;
begin
  UniSession.AddJS('var btn = document.getElementById("timerBtn");' +
    'if (btn) {' + '  btn.dataset.running = "true";' +
    '  btn.classList.add("timerBtn-stop");' +
    '  btn.querySelector(".timerBtn-front").innerHTML = "Süreyi Durdur";' +
    '}');
end;

procedure TYARISMA_FORM.sureButonBaslat;
begin
  UniSession.AddJS('var btn = document.getElementById("timerBtn");' +
    'if (btn) {' + '  btn.dataset.running = "false";' +
    '  btn.classList.remove("timerBtn-stop");' +
    '  btn.querySelector(".timerBtn-front").innerHTML = "Süreyi Başlat";' +
    '}');
end;

procedure TYARISMA_FORM.UniTimer1Timer(Sender: TObject);
begin
  if RemainingSeconds > 0 then
  begin
    Dec(RemainingSeconds);
    UpdateTimeLabel;
  end
  else
  begin
    UniTimer1.Enabled := False;
    TimerRunning := False;
  end;
end;

procedure TYARISMA_FORM.UpdateTimeLabel;
var
  Min, Sec: Integer;
begin
  Min := RemainingSeconds div 60;
  Sec := RemainingSeconds mod 60;

  UniLabel5.Caption := '<div class="sure-wrapper"><span class="sure-text">' +
    Format('%.2d:%.2d', [Min, Sec]) + '</span></div>';
end;

end.
