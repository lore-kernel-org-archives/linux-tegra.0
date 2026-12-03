Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316903;
	b=RAC3m7+E5aYGFko4xsAYfwb/8D2JCBcip5Ur1NnjCvOw6SCV+zNf6gB+91UQGy+7ON8k
	 f5Fpj97FWSFH0cwxMaVfCpa9VXgIMBktZg6+7Jf8EE5Vt+4NXyD2prPXAWz7xH43zFtbA
	 fiyfOkg5HAmfW0uDM3X19uMxg+e/IgN+aDsYfIkji/S2NuhooVGtkI9lazYcBl2mnc6zW
	 Mkaiaa/Kj12tY/dvP4MFCm//2gn2n5jG7AIIz1D7bjyyCjG75Dre0wyr9j+UBVO4KaejM
	 YRjkVCF8dfKESN0PWfodgpiDJZy+8VPODlQJ5QHNsYYb0lvZdHuuBu7qvWUWv4HTxvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316903;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6FqAiZ7DVS7QyF6l6WN1eVRjI2pnxSNutqoFbIDzW7g=;
	b=IlXdL/55TeS4hXd8rPIQUoIP3VtD8IGHV33dxTbcp4cOm5cCXRIQMnoNGPPyKNvR1VKj
	 jnlGrNRCO8ueOaR3pTKLU3L1YAY8Z+bgIobT7N3ihCbWPkBxfKyNaImLYECMzWrN0makp
	 yghj6HtMQaYKHJQS7w/hqA+RlnxmFT5tNubm34RB3BptTJ3AFBnoz9RZOarplHuVrbLN3
	 DfBVZvQjhLpHGRfX86q3MyTESvoCLXcVejTiK7FPDXS6/uJaQ04sP9g8BZAd3jQfscoiR
	 5E0VFil4X7ozWk5fi8FG/CVrlE3OqPY3UbmvnfmnLmnE39B0zDLi9Na8ROXgom4QWMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VRzjrMLL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.25
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010025.outbound.protection.outlook.com [52.101.69.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A52606A32C;
	Thu,  3 Dec 2026 16:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A52606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VRzjrMLL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NoJO45Amm/Qb21qgSakgmbY1VINpAGTkobyUzJjKmprL4MPSnL6Puan7tm11oGcd5OOKY3TU1CmwRMlSMGu6Bxc9VDNeWAwzl1MS2dFqTCb9r4mDTprpjgDANte13WnlHU7jeqS6d9fdC6uLC39QFJ4JZ6tzUjMnt4S66e18jhAwQsW/nxY61Kgx8r7j2iFs0HPzfp/4ifDDmwQxmHwROH3MB6f8I9O/Lq/yy1sIIlRVuUmqd5XlxMQM25jddDENqV+hS6/gmL2+njyOxdKPxVOMcZjMhDM15DvI1Djt+n8ODBEZ1h/JnmCUn1PEOBlKyl37QY4yf9+iJ6WLwJGnvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6FqAiZ7DVS7QyF6l6WN1eVRjI2pnxSNutqoFbIDzW7g=;
 b=uvJ8GaolbGGUGqlD9dgDd4/IFWBgqlXUdratv+qh+A5yO1j71kcOedFLLUBiHtjaDGcChmvEAOyCNh/BgEKa5TLZp3tpMy2D6syckn6wA+xUAwzBt/tXCJfFG3huGS3Z/XmgUQx3GMX7FrjrKRUCONqXFiJZKYLzQQP65kEYT75xb3KzTjjCiWAytpT36zHs9u/CRt0tKGy+EYVarvcNvQ5OCvWwegcys2Fdid9PGDcgczbuCTxSXL5IyZGkJaYhQG0RaeN6SmUr3sQInEff2Bk0yWnEHzEH7JyHt9Qj/7IuzJ8NMSF5LuM5XfIVduZz8anHvbugZyD9BN2DHHGOiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6FqAiZ7DVS7QyF6l6WN1eVRjI2pnxSNutqoFbIDzW7g=;
 b=VRzjrMLL/9Ku2H2F/dVdYlrKm9IZ+oi7ucFaiGMz46chiJ6gSogngHd7sL7aQmS1wd1YHdf1u37k7pwPOoMst3oh//EeXMyK7veDJllOIEB5d1TjKUnQuPTlCiNJibGJIZYbaTo84sc2sS640kZSIaUuHMyBuf84o/5a3Jp8v0djaRKYG4Vc0M2yk89otABY4WIvD3IjCLqXgZCPXVpXLF+K8MsyrkeHY6QDhBhaNUkDRC5njwug3wgtVT4nehixuOBmYh9qhffTFdNFeZhTukw7C4/BsSKslXfFgeXSgxjwejyYhfya6blNlNGKq/HWhYSH5Kg11ZndoAY3ESwEag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB417675.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 16:54:59 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:54:59 +0000
Date: Thu, 3 Dec 2026 10:54:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sameer Pujar <spujar@nvidia.com>,
	Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: Re: [PATCH 4/6] ASoC: mxs-saif: Use devm helpers to register mclk
Message-ID: <axGe2lzUc4_W2qDr@SMW015318>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
 <20261201-s2p-asoc-misc-v1-4-eda774714731@mbzuai.ac.ae>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-s2p-asoc-misc-v1-4-eda774714731@mbzuai.ac.ae>
X-ClientProxiedBy: CPBP307CA0020.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::6)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB417675:EE_
X-MS-PublicTrafficType: Email
client-request-id: b0b01825-e9c5-4fdd-ba10-4c57b0cd8ea8
request-id: 5b8d6522-8666-4ca2-6d06-08df515e2aa4
X-MS-Office365-Filtering-Correlation-Id: 5b8d6522-8666-4ca2-6d06-08df515e2aa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|5023799004|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	Gl43ladb7/aouUhW464Nxi29ahBmDNN3hNSsTHIW/9do3hqGQ1Riw02h8sbtjEEfi7Xdyq+LFfjYE1Q+zBW7BXhcbcrfSRNRH/qnv18apUnaizXACj01A+ZCzYHZdq2rI844cHRN1XfJtx+RMBBYbCXOVeM5Xvj0tEvf+CZTpn7y8lwhWCNjXeS8Lok0vKvTOVXfo1XFTTYZpiOo8U1LwKIDdWP5O/hfsjN8As6fJkOqRWEb+e4vlxfDpYKazFsN9h5NtXteifvrMgUhoNlHh82hqXBcfdwsC16q9ipuMDmTKgAf6gfvbCVlS+x3kOLqVlwGPoCo/2ejtlFItzJMhlwALKNLCSA1tBzsGj4ucybp+gGactQE9KbfPE1dfWzTmbGv11D2HNJoSuBiM8P+csI1wweCv8mk7kZBL/zMcFT6qg6SoNTPzQIka4i1++x717mULjZJZzffTnJY6zVfIYdpNgfOewNF7qMZRZDjEtGCqc/uro1gcT0M6+i31RQDEL6yyRQqrKopqvAxUOlk1ESMlM+UAfD/KU/b0XeyLsIfVOwn6R4r6c5aYSW1imYOCb5fXtyxPF0TM7ufMkCx/ICO58v9mxmM3slyZNC4zQc5ImcP9B3p0zWDCoBqm1KP
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(5023799004)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bLMWCIFGri2QINOvn5owAeEPiA/9dOK5/yUGWS2bKb13egkNS+/X50pMmBty?=
 =?us-ascii?Q?jU5S64khAnFLzxhWeJlLDez0/5hu8pySJXdnClHRRyUTE2bWHuQUbvIX7tXS?=
 =?us-ascii?Q?9/5ztC8h+9eln+c1rZMWePIlV0BjM11KZ2AkfAT/SCgmU7y7EIqvondkOO1+?=
 =?us-ascii?Q?mdlCReCBBQLEK01oiaaBSOlFrsRPKgFj3yHnkLckYfYNEBE9gOblMdQOiquy?=
 =?us-ascii?Q?/2RpmXuQu6nP5DN6Z7UFNYy4jo9Iyss2GunJW6jof2raStLDgxfqZ6aCOaUX?=
 =?us-ascii?Q?tUgA8sAtjMD/wfDLI+rR23enIgxKQSIvPDPWhbk7tcf3huCxniwPi7t0cIV6?=
 =?us-ascii?Q?zLxrU+cz7w/Kps+EzgwnZCMdA7QkexEH4/avxjd+leA8eisvl4yNu6esEt0R?=
 =?us-ascii?Q?odMyHHfg3yyGhE+RfhgbA1OIM+qeWq5A28S0BwMm1QMEYaXpecujj10b5OOY?=
 =?us-ascii?Q?b4afFy6H2/sAr+QBwDiczR5Pqlpzr2PBjbJ2f5wvhgklX53U+Ic0PvRj/sk7?=
 =?us-ascii?Q?zHtVyqk5Ub2g6rZbDvFqZg9nV1b8s5txtarPV0Y7I0V0wRT7gTmNfn4W3hmU?=
 =?us-ascii?Q?garU2XdW8LMHLN4rRCdZSe0O6EbeO9XQXk3T006dOGJp6O7cSnkgYFhFYRpr?=
 =?us-ascii?Q?eHyV2DkqmY7JH24kg29Cj8wkkIpaV5zUbsSYpaZgDpw3eK3x/m/gE/DnRHPN?=
 =?us-ascii?Q?9IFAy+RHAPbRgrvGvSaIALoN6Cl+Yf9jKrbT8FFX1y2R6JwRUqvJgpXqB3nY?=
 =?us-ascii?Q?j0031cqXjEQ1IcWkSX0nPTBwD7Y2eHcIVGPnYg5G2/ZtxPkwkams4CJf5evJ?=
 =?us-ascii?Q?LVJHAfaHqIwVimdn5pACfKwhCpyaVtPLuM24AClhAQ3eywJjSzTn2qgM+nDc?=
 =?us-ascii?Q?N61sU/GeI3rIbb/7Jdpe/mIb0cf7AvJBg10ub7bW7UQM4qB4SazxB0r4Amoe?=
 =?us-ascii?Q?HB+tBoTfIkzmvWwPdqn51kqYDF41tZ4NJJxyw6kzf8vI1UFCOZaCtNJcEJne?=
 =?us-ascii?Q?8mS8cdaOFO6Cbyw7lUE/Pl/mmZXKHk3vPdK5hcrVlGRnZyL+PlIMcUllUNGn?=
 =?us-ascii?Q?VvF+/NqTkKbLV1DLHOW7tH7auDFKc0t25hRev+CAjbAWlsoTaBiMao4KPmoT?=
 =?us-ascii?Q?JsDAmzENdp7ThtO6z/T/X5MY9KR+o7Z7aNYyfmBtGqwx0CTvuMuDLednN/QN?=
 =?us-ascii?Q?JsB11tOr9w0xlzYLfJkSlGuw6v5dKrJS+Fowfa9lIOrEwmnnf5U00puQb5M8?=
 =?us-ascii?Q?uJXsDIjCIF8gJacRucmb3GQJsfZ6O8ew93Hqn/noDLIoFmelgfBEyqZu1ioV?=
 =?us-ascii?Q?Qc3J0pQxSJWADPCVFRLoMFuIO7OmT0L25zcgOtDV9WUTNm9gbg9lp9GtvDPA?=
 =?us-ascii?Q?w/9D3r6ZZH+kQqCplG2/llAHxNEAJqQroDUvEfT0wow3jaZOuOCKvuDwr2GF?=
 =?us-ascii?Q?9rFf4vkt82RB1trYqDZ4ZTN/D0Pfk2OQ9nb8Z7fJfPkvnculNnHbgD2SzfGP?=
 =?us-ascii?Q?5PcJhsSZE0KZhzU3fKbokpA1TLrobkA2+8UFkO/Zf+N8WDkHFHY0qik/f1FU?=
 =?us-ascii?Q?hd9io22jCjBg/P7ajn/0oU9BbDUj4e8R/1YF3cUGodTY/X0tg+cRaoT6nOFk?=
 =?us-ascii?Q?9DBKXhMdNglx84hjGxtuyIcjGsGBC6W3qfA0yqYpRY+X8VoTPkIpGrPafmWh?=
 =?us-ascii?Q?eBShFfAy14V628v2J0lfUv5Po6XGJG+imiBFIz03YG1kcWfTFrY0QUvaxCYh?=
 =?us-ascii?Q?V/b0sShcyHGkduE0ro0CldpDSP/wOftSTs7zR4hg0Z0+MGu9/VyF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b8d6522-8666-4ca2-6d06-08df515e2aa4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:54:59.6675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gPZS1Kz+maW8htrO4QQky23E26PKbqFzQgLpDEfFkL3R2jZwDVwAs+1QmmFM8n2OhxxUjRFTaHfVeiApZUfz+b4taxWrzk2G7wuwZDEI5RaEGjaf6AD+qQkLvg649wvs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB417675

On Tue, Dec 01, 2026 at 11:23:35PM +0400, Arina Kharlamova via B4 Relay wrote:
> [You don't often get email from devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> mxs_saif_mclk_init() registers the "mxs_saif_mclk" divider and an OF
> clock provider for it, and nothing unregisters them. The divider uses
> saif->base + SAIF_CTRL as its register and saif->base is mapped with
> devm_platform_ioremap_resource(). When probe fails later, for example
> with -EPROBE_DEFER from the DMA PCM registration, or the driver is
> unbound, the clock stays registered and points into a mapping that is
> gone.
>
> On the next probe clk_register_divider() returns -EEXIST, which
> mxs_saif_mclk_init() treats as success, so the clock keeps the old
> register address.
>
> Register the divider with devm_clk_hw_register_divider() and the
> provider with devm_of_clk_add_hw_provider(). Both are then removed
> before the register mapping when the driver is unbound or probe fails.
>
> Fixes: 7c9e6150f2e7 ("ASoC: mxs: register saif mclk to clock framework")
> ---
> This also covers the error path fixed by Wentao Liang's patch; only one
> of the two is needed:
> https://lore.kernel.org/all/20261104024048.1508618-1-vulab@iscas.ac.cn/
>
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Your s-o-b need before --- and just after Fixes, other it will be discard
when apply patch.

Frank
