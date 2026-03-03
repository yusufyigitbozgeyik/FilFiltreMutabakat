USE [FILCPM_F24]
GO

/****** Object:  Table [dbo].[MutabakatLinkleri]    Script Date: 3.03.2026 08:43:09 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[MutabakatLinkleri](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Token] [uniqueidentifier] NOT NULL,
	[HesapKodu] [nvarchar](50) NOT NULL,
	[MailAdresi] [nvarchar](255) NULL,
	[OlusturmaTarihi] [datetime] NOT NULL,
	[Kullanildi] [bit] NOT NULL,
 CONSTRAINT [PK_MutabakatLinkleri] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_MutabakatLinkleri_Token] UNIQUE NONCLUSTERED 
(
	[Token] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[MutabakatLinkleri] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO

ALTER TABLE [dbo].[MutabakatLinkleri] ADD  DEFAULT ((0)) FOR [Kullanildi]
GO


