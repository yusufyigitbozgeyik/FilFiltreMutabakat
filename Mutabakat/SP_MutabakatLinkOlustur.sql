USE [FILCPM_F24]
GO

IF OBJECT_ID('dbo.usp_MutabakatLinkOlustur', 'P') IS NOT NULL
    DROP PROCEDURE dbo.usp_MutabakatLinkOlustur;
GO

CREATE PROCEDURE dbo.usp_MutabakatLinkOlustur
    @HesapKod  NVARCHAR(50),
    @Mail      NVARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Token    UNIQUEIDENTIFIER = NEWID();
    DECLARE @BaseUrl  NVARCHAR(256)    = N'https://mutabakat.filfilter.com.tr';
    DECLARE @Link     NVARCHAR(512);
    DECLARE @Unvan    NVARCHAR(255);
    DECLARE @Bakiye   DECIMAL(19,2);
    DECLARE @BakiyeStr NVARCHAR(50);
    DECLARE @BakiyeCinsi NCHAR(1);  /* B = Borç, A = Alacak */
    DECLARE @TarihStr NVARCHAR(10);
    DECLARE @BodyHTML NVARCHAR(MAX);
    DECLARE @Subject  NVARCHAR(500);

    SET @HesapKod = RTRIM(LTRIM(@HesapKod));
    SET @Mail     = NULLIF(RTRIM(LTRIM(@Mail)), N'');
    SET @TarihStr = CONVERT(NVARCHAR(10), GETDATE(), 104);

    INSERT INTO dbo.MutabakatLinkleri (Token, HesapKodu, MailAdresi, OlusturmaTarihi)
    VALUES (@Token, @HesapKod, @Mail, GETDATE());

    SET @Link = @BaseUrl + N'/Onay?token=' + LOWER(CAST(@Token AS NVARCHAR(36)));

    /* VWTAU_CARIBAKIYE'den unvan ve bakiye al */
    SELECT
        @Unvan  = ISNULL(UNVAN, N''),
        @Bakiye = ISNULL(_BAKIYETUTAR, 0)
    FROM dbo.VWTAU_CARIBAKIYE WITH (NOLOCK)
    WHERE HESAPKOD = @HesapKod;

    IF @Unvan = N''
        SET @Unvan = @HesapKod;

    SET @BakiyeStr = REPLACE(REPLACE(FORMAT(@Bakiye, 'N2', 'tr-TR'), CHAR(160), ' '), ' ', '');
    SET @BakiyeCinsi = CASE WHEN @Bakiye >= 0 THEN N'B' ELSE N'A' END;

    /* Mail sadece adres verilmişse gönderilir */
    IF @Mail IS NOT NULL AND @Mail <> N''
    BEGIN
        SET @BodyHTML = N'
<html>
<head><meta http-equiv="Content-Type" content="text/html; charset=utf-8"></head>
<body style="font-family: Calibri, Arial; font-size: 12px;">
<p>FIL FİLTRE A.Ş.<br/>
Vergi No: 3870587597<br/>
GUZELCAY MAH. SEHIT HACA PILOT TEGMEN CAHIT TUTUNCU CD. NO:8 31200 HATAY TURKIYE<br/>
VKN: 3870587597</p>

<p><strong>MUTABAKAT MEKTUBU</strong></p>
<p>Sn: ' + ISNULL(@Unvan, N'') + N'</p>
<p>Şirketimiz nezdindeki cari hesabınız ' + @TarihStr + N' tarihi itibari aşağıdaki gibidir. Mutabık olup olmadığınızı bildirmenizi rica ederiz.</p>

<table border="1" cellpadding="4" cellspacing="0" style="border-collapse: collapse;">
<tr><th>Bakiye</th><th>Cinsi</th><th>B / A</th></tr>
<tr><td>' + @BakiyeStr + N'</td><td>TRL</td><td>' + @BakiyeCinsi + N'</td></tr>
</table>

<p>Cevabınızı vermek için tıklayınız:<br/>
<a href="' + @Link + N'">' + @Link + N'</a></p>

<p>Saygılarımızla<br/>
FIL FİLTRE A.Ş.<br/>
VKN: 3870587597</p>
</body>
</html>';

        SET @Subject = N'Mutabakat Mektubu - ' + ISNULL(@Unvan, @HesapKod);

        EXEC msdb.dbo.sp_send_dbmail
            @profile_name = N'FİL FİLTRE',
            @recipients   = @Mail,
            @subject      = @Subject,
            @body         = @BodyHTML,
            @body_format  = N'HTML';
    END

    SELECT @Link AS OlusturulanLink;
END
GO

/*
-- Manuel test örnekleri (mail gönderir):
EXEC dbo.usp_MutabakatLinkOlustur
    @HesapKod = N'1106002',
    @Mail     = N'yusuf.bozgeyik@filfilter.com.tr';

-- Sadece link üretir, mail göndermez:
EXEC dbo.usp_MutabakatLinkOlustur
    @HesapKod = N'1106002';

-- Parametreli (farklı hesap/mail):
EXEC dbo.usp_MutabakatLinkOlustur
    @HesapKod = N'HESAP_KODUNUZ',
    @Mail     = N'test@ornek.com';
*/
