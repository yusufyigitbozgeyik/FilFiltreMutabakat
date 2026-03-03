procedure btnMutabakatYanitlariOnClick(Sender);
begin
  MutabakatYanitlariWindow.Show;
end;

procedure btnMusteriMutabakatTalebiOnClick(Sender);
begin
  MusteriMutabakatTalebiWindow.Show;
end;

procedure btnTedarikciMutabakatTalebiOnClick(Sender);
begin
  TedarikciMutabakatTalebiWindow.Show;
end;

procedure btnSirketeMailGonderOnClick(Sender);
begin
  SirketeMailGonderWindow.Show;
  if not SirketeMailGonderDataSet.Active then
    SirketeMailGonderDataSet.Open;
end;

procedure btnSirketeMailGonderMailGonderOnClick(Sender);
var
  aDC, aCol, aRec;
  recIdx, i, n, selCount;
  sHesapKod, sSql;
  aHesapKodList;
begin
  if not Assigned(SirketeMailGonderWindow) or not Assigned(SirketeMailGonderWindow.TableView) then
    Exit;
  if not Assigned(DataModule) or not Assigned(DataModule.CommandDataSet) then
  begin
    ShowMessage('CommandDataSet kullanılamıyor.');
    Exit;
  end;
  if SirketeMailGonderDataSet.IsEmpty then
  begin
    ShowMessage('Listede kayıt yok. Önce listeyi açıp kayıt seçiniz.');
    Exit;
  end;

  aDC := SirketeMailGonderWindow.TableView.DataController;
  aCol := SirketeMailGonderWindow.TableView.GetColumnByFieldName('HESAPKOD');
  if not Assigned(aCol) then
  begin
    ShowMessage('HESAPKOD kolonu bulunamadı.');
    Exit;
  end;

  n := 0;
  aHesapKodList := TStringList.Create;
  try
    selCount := 0;
    if Assigned(SirketeMailGonderWindow.TableView.Controller) then
      selCount := SirketeMailGonderWindow.TableView.Controller.SelectedRecordCount;

    if selCount > 0 then
    begin
      for i := 0 to selCount - 1 do
      begin
        aRec := SirketeMailGonderWindow.TableView.Controller.SelectedRecords[i];
        recIdx := aRec.RecordIndex;
        sHesapKod := Trim(VarToStr(aDC.Values[recIdx, aCol.Index]));
        if sHesapKod <> '' then
        begin
          aHesapKodList.Add(sHesapKod);
          Inc(n);
        end;
      end;
    end
    else
    begin
      sHesapKod := Trim(SirketeMailGonderDataSet.FieldByName('HESAPKOD').AsString);
      if sHesapKod <> '' then
      begin
        aHesapKodList.Add(sHesapKod);
        n := 1;
      end;
    end;

    if n = 0 then
    begin
      ShowMessage('Gönderilecek hesap seçilmedi. Listeden satır seçip tekrar deneyin.');
      Exit;
    end;

    for i := 0 to aHesapKodList.Count - 1 do
    begin
      sHesapKod := aHesapKodList[i];
      sSql := 'EXEC dbo.usp_MutabakatLinkOlustur @HesapKod = N' + QuotedStr(sHesapKod) + ', @Mail = N''yusuf.bozgeyik@filfilter.com.tr''';
      try
        DataModule.CommandDataSet.ExecCommandText(sSql);
      except
        on E: Exception do
          ShowMessage('Hesap ' + sHesapKod + ' için hata: ' + E.Message);
      end;
    end;
    ShowMessage(IntToStr(n) + ' hesap için mutabakat maili yusuf.bozgeyik@filfilter.com.tr adresine gönderildi.');
  finally
    aHesapKodList.Free;
  end;
end;

procedure MutabakatYanitlariWindowOnKeyDown(Sender; var Key; ShiftState);
begin
  if Key = 13 then
    MutabakatYanitlariWindowOnDblClick(Sender);
end;

procedure MutabakatYanitlariWindowOnDblClick(Sender);
var
  aFileName;
begin
  if (BakiyeOnayYanitlariListDataSet.RecordCount > 0) and
     (not BakiyeOnayYanitlariListDataSet.FieldByName('FileData').IsNull) then
  begin
    aFileName := BakiyeOnayYanitlariListDataSet.FieldByName('FileName').AsString;
    if aFileName = '' then
      aFileName := 'mutabakat_yanit_' + BakiyeOnayYanitlariListDataSet.FieldByName('Id').AsString;
    aFileName := ClientService.TempPath + aFileName;
    BakiyeOnayYanitlariListDataSet.FieldByName('FileData').SaveToFile(aFileName);
    if FileExists(aFileName) then
      TbpFileHelper.Open(aFileName)
    else
      ShowMessage('Dosya kaydedilemedi.');
  end
  else
    ShowMessage('Geçerli bir dosya bulunamadı.');
end;
