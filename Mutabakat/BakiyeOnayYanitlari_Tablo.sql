USE [FILCPM_F24]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[BakiyeOnayYanitlari](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[HesapKodu] [nvarchar](50) NOT NULL,
	[SirketAdi] [nvarchar](500) NOT NULL,
	[ToplamBakiye] [decimal](18, 2) NOT NULL,
	[Yanit] [int] NOT NULL,
	[FileName] [nvarchar](300) NULL,
	[FileSize] [int] NULL,
	[MimeType] [nvarchar](40) NULL,
	[FileData] [varbinary](max) NULL,
	[Description] [nvarchar](300) NULL,
	[YanitTarihi] [datetime2](7) NOT NULL,
	PRIMARY KEY CLUSTERED ([Id] ASC)
	WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
