unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, uniGUITypes, uniGUIAbstractClasses,
  uniGUIClasses, uniGUIRegClasses, uniGUIForm, uniGUIBaseClasses, uniButton,
  uniPanel, uniScrollBox, uniImage, uniLabel, uniMultiItem, uniListBox,
  NetEncoding, Vcl.Imaging.pngimage, uniHTMLFrame;

type
  TMainForm = class(TUniForm)
    UniPanel1: TUniPanel;
    SorularScrollBox: TUniScrollBox;
    UniPanel2: TUniPanel;
    UniLabel1: TUniLabel;
    UniLabel2: TUniLabel;
    sorularListesi: TUniListBox;
    cevaplarListesi: TUniListBox;
    UniLabel4: TUniLabel;
    UniLabel5: TUniLabel;
    UniHTMLFrame1: TUniHTMLFrame;
    puanlarListesi: TUniListBox;
    UniLabel6: TUniLabel;
    UniLabel3: TUniLabel;
    procedure UniLabel1AjaxEvent(Sender: TComponent; EventName: string;
      Params: TUniStrings);
    procedure UniLabel2AjaxEvent(Sender: TComponent; EventName: string;
      Params: TUniStrings);
    procedure UniLabel3Click(Sender: TObject);
    procedure UniFormShow(Sender: TObject);
    procedure UniLabel6Click(Sender: TObject);
    procedure ShowSwal(const ATitle, AMessage, AIcon: string);
  private
    procedure soruListesiniGorselOlarakOlustur;
    procedure deleteButonClick(Sender: TObject);
    procedure RealignSoruPanelleri;
    { Private declarations }
  public
    { Public declarations }
    eklenecekSoruText, eklenecekCevapText: String;
    soruIndex: Integer;
  end;

function MainForm: TMainForm;

implementation

{$R *.dfm}

uses
  uniGUIVars, MainModule, uniGUIApplication, YarismaForm;

function MainForm: TMainForm;
begin
  Result := TMainForm(UniMainModule.GetFormInstance(TMainForm));
end;

procedure TMainForm.UniFormShow(Sender: TObject);
begin
  soruIndex := 0;
end;

procedure TMainForm.UniLabel1AjaxEvent(Sender: TComponent; EventName: string;
  Params: TUniStrings);
begin
  if EventName = 'inputChanged' then
  begin
    eklenecekSoruText := TNetEncoding.URL.Decode(Params.Values['value']);
  end;
end;

procedure TMainForm.UniLabel2AjaxEvent(Sender: TComponent; EventName: string;
  Params: TUniStrings);
begin
  if EventName = 'inputChanged' then
  begin
    eklenecekCevapText := TNetEncoding.URL.Decode(Params.Values['value']);
  end;
end;

procedure TMainForm.UniLabel3Click(Sender: TObject);
begin
  // SORU EKLE BUTON
  if (eklenecekSoruText = '') or (eklenecekCevapText = '') then
  begin
    ShowSwal('Uyarı', 'Bir soru ve bir cevap girmelisiniz!', 'warning');
  end
  else
  begin
    if eklenecekCevapText.Length > 10 then
    begin
      ShowSwal('Uyarı', 'Cevaplarınız en fazla 10 karakter olabilir!',
        'warning');
    end
    else
    begin
      sorularListesi.Items.AddObject(eklenecekSoruText, TObject(soruIndex));
      cevaplarListesi.Items.AddObject(eklenecekCevapText, TObject(soruIndex));
      puanlarListesi.Items.AddObject((eklenecekCevapText.Length * 100).ToString,
        TObject(soruIndex));
      soruListesiniGorselOlarakOlustur;
      UniSession.AddJS('document.getElementById("soruInput").value = "";');
      UniSession.AddJS('document.getElementById("cevapInput").value = "";');
      eklenecekSoruText := '';
      eklenecekCevapText := '';

    end;

  end;

end;

procedure TMainForm.UniLabel6Click(Sender: TObject);
begin
  if sorularListesi.Items.Count < 2 then
  begin
    ShowSwal('Uyarı', 'En az 2 soru eklemeniz gerekmektedir.', 'warning');
  end
  else
  begin
    YARISMA_FORM.ShowModal;
  end;
end;

procedure TMainForm.RealignSoruPanelleri;
var
  I: Integer;
  P: TUniPanel;
begin
  // Geçici olarak align kapat (DOM kilitlerini kırmak için)
  for I := 0 to SorularScrollBox.ControlCount - 1 do
    if SorularScrollBox.Controls[I] is TUniPanel then
      TUniPanel(SorularScrollBox.Controls[I]).Align := alNone;

  // Tekrar alTop yap
  for I := 0 to SorularScrollBox.ControlCount - 1 do
    if SorularScrollBox.Controls[I] is TUniPanel then
    begin
      P := TUniPanel(SorularScrollBox.Controls[I]);
      P.AlignWithMargins := True;
      P.Align := alTop;
    end;
end;

procedure TMainForm.ShowSwal(const ATitle, AMessage, AIcon: string);
begin
  UniSession.AddJS('Swal.fire({' + '  title: "' + ATitle + '",' + '  html: "' +
    AMessage + '",' + '  icon: "' + AIcon + '",' + '  didOpen: () => {' +
    '    document.querySelector(".swal2-container").style.zIndex = 99999;' +
    '  }' + '});');
end;

procedure TMainForm.deleteButonClick(Sender: TObject);
var
  ID, I: Integer;
  P, Panel: TUniPanel;
begin
  ID := (Sender as TUniLabel).Tag;

  // 🔹 ListBox: ID'ye karşılık gelen index'i BUL
  for I := sorularListesi.Items.Count - 1 downto 0 do
    if Integer(sorularListesi.Items.Objects[I]) = ID then
    begin
      sorularListesi.Items.Delete(I);
      cevaplarListesi.Items.Delete(I);
      puanlarListesi.Items.Delete(I);
      Break;
    end;

  // 🔹 Paneli ID ile bul ve sil
  for I := SorularScrollBox.ControlCount - 1 downto 0 do
  begin
    if (SorularScrollBox.Controls[I] is TUniPanel) then
    begin
      Panel := TUniPanel(SorularScrollBox.Controls[I]);

      // Soru paneli
      if Panel.Tag = ID then
        Panel.Free;

      // Spacer panel (tag = SoruPanel.Tag + 1000 gibi farklı bir aralık kullanabilirsin)
      if Panel.Tag = ID + 1000 then
        Panel.Free;
    end;
  end;

  RealignSoruPanelleri;
  soruIndex := soruIndex - 1;

end;

procedure TMainForm.soruListesiniGorselOlarakOlustur;
var
  SoruPanel, ButonlarPanel, SpacerPanel: TUniPanel;
  SoruCevapLabel, deleteButon, breakerLbl: TUniLabel;
begin
  SoruPanel := TUniPanel.Create(Self);
  SoruPanel.Parent := SorularScrollBox;
  SoruPanel.Align := alTop;
  SoruPanel.Top := (150 * soruIndex) + 150;
  SoruPanel.Caption := '';
  SoruPanel.Height := 110;
  SoruPanel.AlignWithMargins := True;
  SoruPanel.Margins.Right := 15;
  SoruPanel.Name := 'Soru' + soruIndex.ToString;
  SoruPanel.Tag := soruIndex;
  SoruPanel.BorderStyle := ubsnone;
  UniSession.AddJS(SoruPanel.JSName + '.setStyle({' +
    '  border: "1.5px solid #e5e7eb",' + '  borderRadius: "14px",' +
    '  backgroundColor: "#ffffff",' +
    '  boxShadow: "0 6px 16px rgba(0,0,0,0.08)",' + '  position: "relative",' +
    '  zIndex: 99' + '});');

  SpacerPanel := TUniPanel.Create(Self);
  SpacerPanel.Parent := SorularScrollBox;
  SpacerPanel.Align := alTop;
  SpacerPanel.Top := (200 * soruIndex) + 200;
  SpacerPanel.Height := 20;
  SpacerPanel.Caption := '';
  SpacerPanel.BorderStyle := ubsnone;
  SpacerPanel.Tag := soruIndex + 1000;

  ButonlarPanel := TUniPanel.Create(Self);
  ButonlarPanel.Parent := SoruPanel;
  ButonlarPanel.Align := alRight;
  ButonlarPanel.Width := 60;
  ButonlarPanel.AlignWithMargins := True;
  ButonlarPanel.Margins.Right := 10;
  ButonlarPanel.BorderStyle := ubsnone;

  SoruCevapLabel := TUniLabel.Create(Self);
  SoruCevapLabel.Parent := SoruPanel;
  SoruCevapLabel.Caption := '<div class="soruCevap-text">' +
    sorularListesi.Items[soruIndex] +
    '</br><div style="height: 15px;"></div> Cevap: ' + cevaplarListesi.Items
    [soruIndex] + '</br></div>';
  SoruCevapLabel.TextConversion := txtHTML;
  SoruCevapLabel.Align := alleft;
  SoruCevapLabel.AlignWithMargins := True;
  SoruCevapLabel.Margins.Left := 15;
  SoruCevapLabel.Margins.Top := 5;

  deleteButon := TUniLabel.Create(Self);
  deleteButon.Parent := ButonlarPanel;
  deleteButon.Align := alTop;
  deleteButon.Caption :=
    '<div class="pushable-wrapper"><button class="pushable">' +
    '<span class="shadow"></span><span class="edge"></span>' +
    '<span class="front"><i class="fa-solid fa-trash-can"></i></span>' +
    '</button></div>';
  deleteButon.TextConversion := txtHTML;
  deleteButon.AlignWithMargins := True;
  deleteButon.Margins.Top := 30;

  deleteButon.Tag := soruIndex;
  deleteButon.OnClick := deleteButonClick;

  soruIndex := soruIndex + 1;

end;

initialization

RegisterAppFormClass(TMainForm);

end.
