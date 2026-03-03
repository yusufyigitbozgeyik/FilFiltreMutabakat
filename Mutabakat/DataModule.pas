var
  BakiyeOnayYanitlariListDataSet,
  MusteriMutabakatDataSet,
  TedarikciMutabakatDataSet,
  SirketeMailGonderDataSet;

procedure CreateDataSets();
begin
  DataModule.ModuleKeys.Add('ID');

  CreateBakiyeOnayYanitlariListDataSet();
  CreateMusteriMutabakatDataSet();
  CreateTedarikciMutabakatDataSet();
  CreateSirketeMailGonderDataSet();

  // Tüm pencereler sadece görüntüleme; kayıt yok
  DataModule.DataSetListOnSave.Clear;
  DataModule.DataSetListOnDelete.Clear;
end;

procedure CreateBakiyeOnayYanitlariListDataSet();
begin
  BakiyeOnayYanitlariListDataSet := TbpModuleDataSet.Create(DataModule);
  BakiyeOnayYanitlariListDataSet.Name := 'BakiyeOnayYanitlariListDataSet';
  BakiyeOnayYanitlariListDataSet.Caption := 'Mutabakat Yanıtları';
  BakiyeOnayYanitlariListDataSet.ReadOnly := True;

  BakiyeOnayYanitlariListDataSet.SQLItems.TableNames := 'BakiyeOnayYanitlari';
  BakiyeOnayYanitlariListDataSet.SQLItems.TableAliases := 'BakiyeOnayYanitlari';
  BakiyeOnayYanitlariListDataSet.SQLItems.TableReferences := 'BakiyeOnayYanitlari';
  BakiyeOnayYanitlariListDataSet.SQLItems.TableCaptions := 'Mutabakat Yanıtları';

  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('Id');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('HesapKodu');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('SirketAdi');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('ToplamBakiye');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('Yanit');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('FileName');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('FileSize');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('MimeType');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('FileData');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('Description');
  BakiyeOnayYanitlariListDataSet.SQLItems[0].Columns.Add('YanitTarihi');

  BakiyeOnayYanitlariListDataSet.SQLItems[0].KeyFieldNames := '';
end;

procedure CreateMusteriMutabakatDataSet();
var
  aSQLItem;
begin
  MusteriMutabakatDataSet := TbpModuleDataSet.Create(DataModule);
  MusteriMutabakatDataSet.Name := 'MusteriMutabakatDataSet';
  MusteriMutabakatDataSet.Caption := 'Müşteri Mutabakat Talebi';
  MusteriMutabakatDataSet.ReadOnly := True;
  MusteriMutabakatDataSet.IndexFieldNames := 'HESAPKOD';
  MusteriMutabakatDataSet.PacketRecords := 100;

  // Ana tablo CARKRT: tüm hesap kodları listelenir; FILMUTABAKAT ve VWTAU_CARIBAKIYE join
  MusteriMutabakatDataSet.SQLItems.TableNames := 'CARKRT,FILMUTABAKAT,VWTAU_CARIBAKIYE';
  MusteriMutabakatDataSet.SQLItems.TableAliases := 'CARKRT,FILMUTABAKAT,VWTAU_CARIBAKIYE';
  MusteriMutabakatDataSet.SQLItems.TableReferences := 'CARKRT,FILMUTABAKAT,VWTAU_CARIBAKIYE';
  MusteriMutabakatDataSet.SQLItems.TableCaptions := 'Cari,Mutabakat,Bakiye';

  aSQLItem := MusteriMutabakatDataSet.SQLItems[0];
  aSQLItem.Columns.Add('HESAPKOD');
  aSQLItem.Columns.Add('UNVAN');
  aSQLItem.Columns.Add('DOVIZCINS');
  aSQLItem.Columns.Add('EMAIL1');
  aSQLItem.KeyFieldNames := '';

  aSQLItem := MusteriMutabakatDataSet.SQLItems[1];
  aSQLItem.Columns.Add('ID');
  aSQLItem.Columns.Add('MAILGONDER');
  aSQLItem.Columns.Add('HESAPKOD');
  aSQLItem.Columns.Add('GIRENKULLANICI');
  aSQLItem.Columns.Add('GIRENTARIH');
  aSQLItem.Join.Add('HESAPKOD', 'HESAPKOD', MusteriMutabakatDataSet.SQLItems[0]);
  MusteriMutabakatDataSet.LookupItems.Add(MusteriMutabakatDataSet.SQLItems[1]);

  aSQLItem := MusteriMutabakatDataSet.SQLItems[2];
  aSQLItem.Columns.Clear;
  aSQLItem.Columns.Add('UNVAN2');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_BORCTUTAR]', 'BORCTUTAR');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_ALACAKTUTAR]', 'ALACAKTUTAR');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_BAKIYETUTAR]', 'BAKIYETUTAR');
  aSQLItem.Join.Add('HESAPKOD', 'HESAPKOD', MusteriMutabakatDataSet.SQLItems[0]);
  MusteriMutabakatDataSet.LookupItems.Add(MusteriMutabakatDataSet.SQLItems[2]);
end;

procedure CreateTedarikciMutabakatDataSet();
var
  aSQLItem;
begin
  TedarikciMutabakatDataSet := TbpModuleDataSet.Create(DataModule);
  TedarikciMutabakatDataSet.Name := 'TedarikciMutabakatDataSet';
  TedarikciMutabakatDataSet.Caption := 'Tedarikçi Mutabakat Talebi';
  TedarikciMutabakatDataSet.ReadOnly := True;
  TedarikciMutabakatDataSet.IndexFieldNames := 'HESAPKOD';
  TedarikciMutabakatDataSet.PacketRecords := 100;

  // Ana tablo CARKRT: tüm hesap kodları listelenir; FILMUTABAKAT ve VWTAU_CARIBAKIYE join
  TedarikciMutabakatDataSet.SQLItems.TableNames := 'CARKRT,FILMUTABAKAT,VWTAU_CARIBAKIYE';
  TedarikciMutabakatDataSet.SQLItems.TableAliases := 'CARKRT,FILMUTABAKAT,VWTAU_CARIBAKIYE';
  TedarikciMutabakatDataSet.SQLItems.TableReferences := 'CARKRT,FILMUTABAKAT,VWTAU_CARIBAKIYE';
  TedarikciMutabakatDataSet.SQLItems.TableCaptions := 'Cari,Mutabakat,Bakiye';

  aSQLItem := TedarikciMutabakatDataSet.SQLItems[0];
  aSQLItem.Columns.Add('HESAPKOD');
  aSQLItem.Columns.Add('UNVAN');
  aSQLItem.Columns.Add('DOVIZCINS');
  aSQLItem.Columns.Add('EMAIL1');
  aSQLItem.KeyFieldNames := '';

  aSQLItem := TedarikciMutabakatDataSet.SQLItems[1];
  aSQLItem.Columns.Add('ID');
  aSQLItem.Columns.Add('MAILGONDER');
  aSQLItem.Columns.Add('HESAPKOD');
  aSQLItem.Columns.Add('GIRENKULLANICI');
  aSQLItem.Columns.Add('GIRENTARIH');
  aSQLItem.Join.Add('HESAPKOD', 'HESAPKOD', TedarikciMutabakatDataSet.SQLItems[0]);
  TedarikciMutabakatDataSet.LookupItems.Add(TedarikciMutabakatDataSet.SQLItems[1]);

  aSQLItem := TedarikciMutabakatDataSet.SQLItems[2];
  aSQLItem.Columns.Clear;
  aSQLItem.Columns.Add('UNVAN2');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_BORCTUTAR]', 'BORCTUTAR');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_ALACAKTUTAR]', 'ALACAKTUTAR');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_BAKIYETUTAR]', 'BAKIYETUTAR');
  aSQLItem.Join.Add('HESAPKOD', 'HESAPKOD', TedarikciMutabakatDataSet.SQLItems[0]);
  TedarikciMutabakatDataSet.LookupItems.Add(TedarikciMutabakatDataSet.SQLItems[2]);
end;

procedure CreateSirketeMailGonderDataSet();
var
  aSQLItem;
begin
  SirketeMailGonderDataSet := TbpModuleDataSet.Create(DataModule);
  SirketeMailGonderDataSet.Name := 'SirketeMailGonderDataSet';
  SirketeMailGonderDataSet.Caption := 'Şirkete Mail Gönder';
  SirketeMailGonderDataSet.ReadOnly := True;
  SirketeMailGonderDataSet.IndexFieldNames := 'HESAPKOD';
  SirketeMailGonderDataSet.PacketRecords := 500;

  SirketeMailGonderDataSet.SQLItems.TableNames := 'VWTAU_CARIBAKIYE';
  SirketeMailGonderDataSet.SQLItems.TableAliases := 'VWTAU_CARIBAKIYE';
  SirketeMailGonderDataSet.SQLItems.TableReferences := 'VWTAU_CARIBAKIYE';
  SirketeMailGonderDataSet.SQLItems.TableCaptions := 'Cari Bakiye';

  aSQLItem := SirketeMailGonderDataSet.SQLItems[0];
  aSQLItem.Columns.Add('HESAPKOD');
  aSQLItem.Columns.Add('UNVAN');
  aSQLItem.Columns.Add('UNVAN2');
  aSQLItem.Columns.Add('VERGIHESAPNO');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_BORCTUTAR]', 'BORCTUTAR');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_ALACAKTUTAR]', 'ALACAKTUTAR');
  aSQLItem.Columns.AddExpression('VWTAU_CARIBAKIYE.[_BAKIYETUTAR]', 'BAKIYETUTAR');
  aSQLItem.KeyFieldNames := '';
end;
