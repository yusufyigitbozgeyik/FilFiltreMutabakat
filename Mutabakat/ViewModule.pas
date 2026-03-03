var
  MutabakatYanitlariWindow,
  MusteriMutabakatTalebiWindow,
  TedarikciMutabakatTalebiWindow,
  SirketeMailGonderWindow,
  btnMutabakatYanitlari, btnMusteriMutabakatTalebi, btnTedarikciMutabakatTalebi,
  btnSirketeMailGonder, btnSirketeMailGonderMailGonder;

procedure CreateComponents();
begin
  CreateMutabakatYanitlariWindow();
  CreateMusteriMutabakatTalebiWindow();
  CreateTedarikciMutabakatTalebiWindow();
  CreateSirketeMailGonderWindow();
  PrepareMenuBar();
  BakiyeOnayYanitlariListDataSet.Open;
end;

procedure CreateMutabakatYanitlariWindow();
begin
  MutabakatYanitlariWindow := TbpSearchViewWindow.Create(ViewModule);
  MutabakatYanitlariWindow.Name := 'MutabakatYanitlariWindow';
  MutabakatYanitlariWindow.Caption := 'Mutabakat Yanıtları';
  MutabakatYanitlariWindow.DataSet := BakiyeOnayYanitlariListDataSet;
  MutabakatYanitlariWindow.ReadOnly := True;

  MutabakatYanitlariWindow.TableView.OnKeyDown := @MutabakatYanitlariWindowOnKeyDown;
  MutabakatYanitlariWindow.TableView.OnDblClick := @MutabakatYanitlariWindowOnDblClick;
end;

procedure CreateMusteriMutabakatTalebiWindow();
begin
  MusteriMutabakatTalebiWindow := TbpSearchViewWindow.Create(ViewModule);
  MusteriMutabakatTalebiWindow.Name := 'MusteriMutabakatTalebiWindow';
  MusteriMutabakatTalebiWindow.Caption := 'Müşteri Mutabakat Talebi';
  MusteriMutabakatTalebiWindow.DataSet := MusteriMutabakatDataSet;
  MusteriMutabakatTalebiWindow.ReadOnly := True;
end;

procedure CreateTedarikciMutabakatTalebiWindow();
begin
  TedarikciMutabakatTalebiWindow := TbpSearchViewWindow.Create(ViewModule);
  TedarikciMutabakatTalebiWindow.Name := 'TedarikciMutabakatTalebiWindow';
  TedarikciMutabakatTalebiWindow.Caption := 'Tedarikçi Mutabakat Talebi';
  TedarikciMutabakatTalebiWindow.DataSet := TedarikciMutabakatDataSet;
  TedarikciMutabakatTalebiWindow.ReadOnly := True;
end;

procedure CreateSirketeMailGonderWindow();
var
  aItemLink;
begin
  SirketeMailGonderWindow := TbpSearchViewWindow.Create(ViewModule);
  SirketeMailGonderWindow.Name := 'SirketeMailGonderWindow';
  SirketeMailGonderWindow.Caption := 'Şirkete Mail Gönder';
  SirketeMailGonderWindow.DataSet := SirketeMailGonderDataSet;
  SirketeMailGonderWindow.ReadOnly := True;
  if Assigned(SirketeMailGonderWindow.TableView) and Assigned(SirketeMailGonderWindow.TableView.OptionsSelection) then
    SirketeMailGonderWindow.TableView.OptionsSelection.MultiSelect := True;

  btnSirketeMailGonderMailGonder := TbpBarHelper.CreateButton(SirketeMailGonderWindow.BarManager, 'btnSirketeMailGonderMailGonder', 'Seçilenlere Mail Gönder');
  btnSirketeMailGonderMailGonder.PaintStyle := psCaptionGlyph;
  btnSirketeMailGonderMailGonder.OnClick := @btnSirketeMailGonderMailGonderOnClick;

  if Assigned(SirketeMailGonderWindow.MainBar) then
  begin
    SirketeMailGonderWindow.MainBar.LockUpdate := True;
    aItemLink := SirketeMailGonderWindow.MainBar.ItemLinks.Insert(0);
    aItemLink.Item := btnSirketeMailGonderMailGonder;
    aItemLink.ViewLevels := [ivlSmallIconWithText];
    aItemLink.BeginGroup := True;
    SirketeMailGonderWindow.MainBar.LockUpdate := False;
  end;
end;

procedure PrepareMenuBar();
var
  aModuleBar, aItemLink;
begin
  btnMutabakatYanitlari := TbpBarHelper.CreateLargeButton(ViewModule.MainForm.BarManager, 'btnMutabakatYanitlari', 'Mutabakat Yanıtları', 'Module');
  btnMutabakatYanitlari.OnClick := @btnMutabakatYanitlariOnClick;

  btnMusteriMutabakatTalebi := TbpBarHelper.CreateLargeButton(ViewModule.MainForm.BarManager, 'btnMusteriMutabakatTalebi', 'Müşteri Mutabakat Talebi', 'Module');
  btnMusteriMutabakatTalebi.OnClick := @btnMusteriMutabakatTalebiOnClick;

  btnTedarikciMutabakatTalebi := TbpBarHelper.CreateLargeButton(ViewModule.MainForm.BarManager, 'btnTedarikciMutabakatTalebi', 'Tedarikçi Mutabakat Talebi', 'Module');
  btnTedarikciMutabakatTalebi.OnClick := @btnTedarikciMutabakatTalebiOnClick;

  btnSirketeMailGonder := TbpBarHelper.CreateLargeButton(ViewModule.MainForm.BarManager, 'btnSirketeMailGonder', 'Şirkete Mail Gönder', 'Module');
  btnSirketeMailGonder.OnClick := @btnSirketeMailGonderOnClick;

  aModuleBar := TbpBarHelper.BarByName(ViewModule.MainForm.BarManager, 'ModuleBar');
  if Assigned(aModuleBar) then
  begin
    aModuleBar.Visible := True;
    aItemLink := aModuleBar.ItemLinks.Add;
    aItemLink.Item := btnMutabakatYanitlari;
    aItemLink := aModuleBar.ItemLinks.Add;
    aItemLink.Item := btnMusteriMutabakatTalebi;
    aItemLink := aModuleBar.ItemLinks.Add;
    aItemLink.Item := btnTedarikciMutabakatTalebi;
    aItemLink := aModuleBar.ItemLinks.Add;
    aItemLink.Item := btnSirketeMailGonder;
  end;
end;
