Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847832;
	b=5lH6GudSQ+dLVg3UBoj5+qdzaL10qkaPotB7ds2uy0ar4RaC5G4fLMDvtGOvB9/GWUwW
	 Q+adWwhNoKuay7PvCfltx5xfVyohJxZrIdCp8D/A41VWBj7limv2DiHvY5VBhifpIOtrP
	 ALVPQ0bI1sQ4X6/BGkCa7odo6HnwP1bM9TAYuWbnOuldLRyWSkv56u43uzOO6i4q9jWZz
	 08lCEaCdqmUCNYAK58kne0Qzwm/orScu5XEPqFJ3kz67bC4KoCBs94uvxPIBnTF5U8DWu
	 T0blCHlKxjJulaqEEE0qSqMLAS0bAKTRBH6XqpCm5t5YvUi3mdRtjscee+LvEYPMimw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847832;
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
	bh=5lm3OB19k/Fy/cUHiYORChGVV2OpBYGIdzU/1X9UQ4A=;
	b=XafFfNrZqcu25QAyL1KQqRkRGud6GoRod3hAlc442FoLknS/Fh1+VN/agmyPhXSnPI33
	 XvNK/o1ZGnTP+lvY5y8gccFXc77BRlLxdDVk1FsCWIWx8HeYD98iLMmk3vtGByWvDCZhg
	 wxra0r1RaKVu7c5JnEmfSxQTzSsMT00y5AVJf2OMWaaZDndCBGXPo3l1+XcR+2Tp+4IJ7
	 X1u3TOiySykS3TNNANtx040onRtSsfKOd+ajoQvI+A68QZuIhszd46QAzpL9NZG+rQKMu
	 NrauOkVDyAZQyyZ1YSlEYxywRRxip0Tvp9/UWK5EntDwPZjz2smMllixto9tamWFb7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aboE2gdC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013001.outbound.protection.outlook.com [40.107.162.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1283A606A31A;
	Wed,  9 Dec 2026 20:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1283A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aboE2gdC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wgHSClYeX+Ug4b/Mrrij7tsc8oLPIj+pzvgVWa+KC/7zTqzg+kr0Jw34ALPLkOVmreKTYGr5I78S0JZ3ugh+35LBGwgv8bkHznJ2kYJEuwvlgPA1lHss7davuTM2M/S9+XECgDKmUXkiG8TUj9PRQ1Wspr9+kK1b/tlL7dFJqMta9YOCBYCvp93JVJ5S9Tb5YCEsCkzSf1QZANv5IafXqc3fqPwTtSNTkNLAHgfIM2DBeenCIZx6R/1PnNKuwX7+7mHgdeNHjVlSFn05WVs4+Fl9Rw06jhI/fptgptGbuyHpfYD3i5I/PBfS8x58dgWkBUnqDgthfjZowhSCBy8mNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5lm3OB19k/Fy/cUHiYORChGVV2OpBYGIdzU/1X9UQ4A=;
 b=ww+4uiPzziwWSBuzN8z1dauQgxCDz24e1NcxVDSTjXXKKiCsLQFk9CSjvjqhsyb4e0Cpd6tHrlrW1taLAHUsfah/oLGk2KVKVUd4JUDNTZwOAMPfa5dhvdMdpVmMHyDGlgGDvmMdpKdhr4uLgNmofC4iPE1XhRAJB3BAnEvnCDQhAMJ4yrDBzAj5vRPTsiHB56I45Ov2Yz8xOhnbk71HXMk6jFsK0GSIDlhHfYLGs1GoVG9aYX2PpLzuBs3Qgd3ZIwgJn7vfh3VC6fmeUSbGwKmBZzOftMzzGAvsygkrQZ0qcEDL2PS21ZpoQ2Es4lQkoV3/yAumlDd6j+DvDjxrGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5lm3OB19k/Fy/cUHiYORChGVV2OpBYGIdzU/1X9UQ4A=;
 b=aboE2gdCpTlkgiU55/EmcaJYM18pyhh9FsxJ8LEPPwCPsdqOH0T0EaaEA73cI7xUlCAA1KXP/U6N01pMWsceZQZ5Mp/R5pZcyOPK1qAmYmnQVXp7jPikNG/VxPfXbktZqoQBgsiyWgcbpFfDQV9uC+DJwUyOs/tQoL+UUBlI5bYZm3NTmvowvFtiec2YlNejjKdROjS/EZq0LmtxAthSBojke5qjV//ywG/e+kppw0SA1+PCrcVOZKqGI/7zgo9xBrcSa9PxFe5qUM9KbgkE0Zf4qv5MGS4HEBXGv13SosESvHmZvBfweEb11Qcc3pam1rMMwXg3UbPspw5B1KtQng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MMZPR04MB103530.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 20:23:49 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:23:49 +0000
Date: Wed, 9 Dec 2026 14:23:40 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Jon Hunter <jonathanh@nvidia.com>, Frank Li <Frank.Li@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-tegra@vger.kernel.org
Subject: Re: [PATCH v5 23/30] dmaengine: tegra20-apb: use channel BH helpers
Message-ID: <axm4zOUO4jYMVtWE@SMW015318>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
X-ClientProxiedBy: CPH2EPF00000141.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::61c) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MMZPR04MB103530:EE_
X-MS-PublicTrafficType: Email
client-request-id: ac5b11d7-a461-4fc7-a0b9-9b5386b9ddbb
request-id: 700ea5d6-b569-41fe-45a6-08df56325538
X-MS-Office365-Filtering-Correlation-Id: 700ea5d6-b569-41fe-45a6-08df56325538
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|7416014|18002099003|22082099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|10067099003|261009223027099003|4143699003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	+GPbro0YWPYQt45nlkf7th9lZIoIwJvyvIdbn+D1lY9GDzKWzwoBnp+lGfkUSIGhSGNTbqryG0LG8BXsy2A2qb/VztsDxVZyUNCKQX6y4kdSqAvTF9snMk7ZG73noGiqXJJW/uMYd+3oEXDn2xFxk9auKzCxlK4AeD2rxiJs0ZyDmf7ghmWO+pr/u4IliYU7YMd1KkI8kl2y9uBL9bNMOiOt85mSBT8V8tXUYURd4XWJUji/Rvy8iQmFhK2U36pEUWsLFJkxj36VQmDA1YCcaxuT5d+g8taueguzq9TUHpuHjq1/c9S9H2id5kMuumoEcOZh3ctntRYOVFxJTcKTwQyKFG3oXMe4jwu0H+zJqLb6eNrFEvjl2usw1KqVgrJKkFFeUMVB7Q7rLJQv6db9otbH457FPA+jngB3HIH4h9Dyu3DjQMzfMZEcXYkcpv5wKzyT2zxeBqx2cyFnIfQb7sk3v0Xo1rRBeyk8yhkbMKEuYCoelZUlzBLW1tQSexx6Wz8DdSXMs8pSgykNt1KCpDlTAvmqEx4edcBI4MEYYLXwVtjhusSRnYCPfAF1uQNmG9IK+wdDsae1w4BSSmN/VJzUcShGMSajk/SVuyVIW0zwb0OIXf9xnTOBuxi/CHZW6IOPdt/cvI3B/wHybXMMbhYWsgc6UhaxiRmvWqI9ouI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(7416014)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tMYzb0XsBCzbbOzYamjcWyntWeIm3gjyDALIFhnA3iNNk89vZ69InksYHeGR?=
 =?us-ascii?Q?g9g3PrLXBDSH4p2SwYxeaFNN1CoDqJvLps3iF//Uzqzlfh4c9R4hXIAwCseQ?=
 =?us-ascii?Q?ML9EDIXzJzxmQ3UKYG9s2VPHiPkjJWgYjZeskIlHwG3MXvPvZiqS/tynIMWi?=
 =?us-ascii?Q?gwDf7UJhECk0bMA7kqn2r2DWM8Aw1kMJnCHmYU42FemRNRIHbw8QSrqLQl1x?=
 =?us-ascii?Q?+pzh81Gb6yMERjQ5uGt2E03i+Sk38iaeoj9gDZXFkl3oBXqysJwUPMvs5xZj?=
 =?us-ascii?Q?ZPwBgIhpsndjVTxhVdXrypBRUpjH2HOd9mTyLkSod0m31Sc910tvYF7gdH1e?=
 =?us-ascii?Q?JYBDqm1zsRHtmCImo/w8uuvuqhE3GOpAjvex2EjhTVKe5j/S0mDwhGlsMC/b?=
 =?us-ascii?Q?QH4fWRA6GfXfUPHh9HU5tDfpipeqkJ3RmAZXsYHnXMM0GSxw1aoLC7rC2XpX?=
 =?us-ascii?Q?KUYthTZbDIH3GHvCTIUgOeiBlf78FEFMAqfgm4TNkaHyUo8M6lu8lyM0YeO2?=
 =?us-ascii?Q?ab8UytnFgKeNyLsfTpy9JhIWaGPz3E1Jej1nmhsXLPfueBWan2fFfxWjVAPr?=
 =?us-ascii?Q?680Q7My9KEHsk6InmYRyUIl/uxddx3ErbhnJBN1FSP/LAnwCY/I8IeH5coc1?=
 =?us-ascii?Q?fsrg0Vv6Sa49Mn0JfeajG3kxCEPp+6/lFrmsw36DBeTV5C2JGKfXMeLJRcxI?=
 =?us-ascii?Q?CtUHlQHDTzH4sOYdrT47eckgs83zy7kNG+IgLU27smU7BR4JFCvmtZJDVfyT?=
 =?us-ascii?Q?j4tNNG/1h3Fq5r0LvHgpniCk9REguiLoWnzSkTsjU/TBWi5uQq4QEhkRhHsi?=
 =?us-ascii?Q?FW/nJORlLEqfw1Pys/LZR8GCAsqhbYyYQeMP/H6VF8VSMwt6D0cwbh0BTOyw?=
 =?us-ascii?Q?f7ehLcc46Cngy8uNklAW5b7VPlQxBTnaHx/lwMlYyx/evAFoCEz8qo0GcWbd?=
 =?us-ascii?Q?UZzpeMEg8MtqNcPmBCwO/MLPUD1FOMDdFxIQtPNb3Vk7PVg/QY066HgQIPFk?=
 =?us-ascii?Q?rUofzbZZ3QBI52jnpZgYCQDqlL+6uPAvjnWYk6/d+F2UwxNapQFSq6CSps0q?=
 =?us-ascii?Q?r8tWEeJECvWxdXIlnz/mTvZuCezUmdgFy9FfyLTKek4Az1g14U6dhpmJc72p?=
 =?us-ascii?Q?JG8cqmYWK7Vkmfh34/jZNEPD+Hn/Jz+98RNsipq3Q23xXFy6SJ94mcJI6ylj?=
 =?us-ascii?Q?to4gSjbENwFWqYq2n688GmHdtSBAxRXiGaw0UHH2MjVJk+mEQCskeDnHkogJ?=
 =?us-ascii?Q?+GB5HAlvHem4RgQ/SmU6oI1c380+V0sHuze/B+2VqV+7d4cwATTRsuQ4maVp?=
 =?us-ascii?Q?FZCa7dWgdAcabPhGjAdN4QbTpnIOLpSzhVoiY9yXw7imIlZxJlMLZQWniAFf?=
 =?us-ascii?Q?txlSLQxpjBroyIf5SNyNxMhS62PBpeSgAj2kSOXgvJJI0Bsqn5D/P33dmoX9?=
 =?us-ascii?Q?7W/ZqKDGwZrOX9briQ+o9SVSt5wSY1/bBs6g9w7/ICy6goAxGRAFk5TP/hR+?=
 =?us-ascii?Q?0Rl6zPDGqKdrNX63Nc2vlh+Eo36oGbiQXtTufsjiKv44KnKxW84tRLBU1QjX?=
 =?us-ascii?Q?YvpR7sMi0TcmFUHMdKNIDItvZBgv6u2Ly+hTI2YJidRndd9QBIDl+WjRhnHE?=
 =?us-ascii?Q?WTPkZUI/BjvPkg7Dif59QLkkEqMg+hv5AsN9lnIavBTmUP9EJRGuz2MnLQBM?=
 =?us-ascii?Q?GjSiogMqUxyuGPIZkj/ANmaLLopDpw2tuytIiFN3n1fUnEUMaO0Av2NZPype?=
 =?us-ascii?Q?mkyf2K2s7DyVyRFNrfVNBKvb5AH0iHOev2huzVGlzTzU8mL2Fgph?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 700ea5d6-b569-41fe-45a6-08df56325538
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:23:49.0762
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7FXsevWG3cjldLV0mNdQ+dGHX0cdlKSiDJXuTM4CrSwUP4oA0YtjXWMbAdrQqLSzZVFQh1Ib2nDRrJ+IL1Yx/ukpsRV01+BIZBZs4zT0EDULlutyTQG4K2ziD0VU5D8I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB103530

On Tue, Dec 08, 2026 at 07:19:40AM -0800, Allen Pais wrote:
> Switch the per-channel tasklet to dmaengine_*_bh so completion handling
> runs through the shared per-channel deferral mechanism.
>
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/tegra20-apb-dma.c | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
> index 7ff8c0241f61f..2eca4a2567cb2 100644
> --- a/drivers/dma/tegra20-apb-dma.c
> +++ b/drivers/dma/tegra20-apb-dma.c
> @@ -194,9 +194,8 @@ struct tegra_dma_channel {
>  	struct list_head	free_dma_desc;
>  	struct list_head	cb_desc;
>
> -	/* ISR handler and tasklet for bottom half of isr handling */
> +	/* ISR handler for bottom-half processing */
>  	dma_isr_handler		isr_handler;
> -	struct tasklet_struct	tasklet;
>
>  	/* Channel-slave specific configuration */
>  	unsigned int slave_id;
> @@ -632,9 +631,10 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
>  	}
>  }
>
> -static void tegra_dma_tasklet(struct tasklet_struct *t)
> +static void tegra_dma_tasklet(struct dma_chan *chan)
>  {
> -	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
> +	struct tegra_dma_channel *tdc = container_of(chan, struct tegra_dma_channel,
> +						     dma_chan);
>  	struct dmaengine_desc_callback cb;
>  	struct tegra_dma_desc *dma_desc;
>  	unsigned int cb_count;
> @@ -670,7 +670,7 @@ static irqreturn_t tegra_dma_isr(int irq, void *dev_id)
>  	if (status & TEGRA_APBDMA_STATUS_ISE_EOC) {
>  		tdc_write(tdc, TEGRA_APBDMA_CHAN_STATUS, status);
>  		tdc->isr_handler(tdc, false);
> -		tasklet_schedule(&tdc->tasklet);
> +		dmaengine_schedule_bh(&tdc->dma_chan);
>  		wake_up_all(&tdc->wq);
>  		spin_unlock(&tdc->lock);
>  		return IRQ_HANDLED;
> @@ -819,7 +819,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
>  	 */
>  	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
>
> -	tasklet_kill(&tdc->tasklet);
> +	dmaengine_kill_bh(&tdc->dma_chan);
>
>  	pm_runtime_put(tdc->tdma->dev);
>  }
> @@ -1317,7 +1317,7 @@ static void tegra_dma_free_chan_resources(struct dma_chan *dc)
>  	dev_dbg(tdc2dev(tdc), "Freeing channel %d\n", tdc->id);
>
>  	tegra_dma_terminate_all(dc);
> -	tasklet_kill(&tdc->tasklet);
> +	dmaengine_kill_bh(&tdc->dma_chan);
>
>  	list_splice_init(&tdc->pending_sg_req, &sg_req_list);
>  	list_splice_init(&tdc->free_sg_req, &sg_req_list);
> @@ -1511,7 +1511,7 @@ static int tegra_dma_probe(struct platform_device *pdev)
>  		tdc->id = i;
>  		tdc->slave_id = TEGRA_APBDMA_SLAVE_ID_INVALID;
>
> -		tasklet_setup(&tdc->tasklet, tegra_dma_tasklet);
> +		dmaengine_init_bh(&tdc->dma_chan, tegra_dma_tasklet);
>  		spin_lock_init(&tdc->lock);
>  		init_waitqueue_head(&tdc->wq);
>
> @@ -1617,7 +1617,7 @@ static int __maybe_unused tegra_dma_dev_suspend(struct device *dev)
>  	for (i = 0; i < tdma->chip_data->nr_channels; i++) {
>  		struct tegra_dma_channel *tdc = &tdma->channels[i];
>
> -		tasklet_kill(&tdc->tasklet);
> +		dmaengine_kill_bh(&tdc->dma_chan);
>
>  		spin_lock_irqsave(&tdc->lock, flags);
>  		busy = tdc->busy;
> --
> 2.43.0
>
