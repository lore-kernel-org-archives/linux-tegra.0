Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367749;
	b=gmj1CJwWXsw1Neq0EIFixSyAo6OZTORq4IS7haglD3P6GpYizmzzbl3jHNhR5XSy05QO
	 1R244eaYuHjwKfKxpa8/vD0AyzbI4NLjg+ENnpSuqVt633kX69u0tme2To9H4My7BP+89
	 o3TRCFpuhEutoHs4+U7K5jv0shus75BnGIPLMK3hXrmGi7OxC4NlNTGjollRoqcrGvTbZ
	 /PWfL7QZat3O3SykPHqP+s/FMhF095IX1VgV+Tn7J3tghRtmRDgQHam/PWgfirS9YdNqz
	 /4Jg9sKNJJ1GWeZz4I0nR++7yOaR2P/2mXf8R4nHwor8jmerDnowrmAwyENgqTgDdYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367749;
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
	bh=96B30lVUddbv5F1+0QyTfWBpuDcE2HfFh0NNsZSpC84=;
	b=ZcZxC1zhJQSMmmUaI1pINcpk6qN7t+xDPLCvzMXB08nDIDIuytBdobjaWOpoC8OQRqv6
	 Pu6RctfiH+rnoh3MrQHbgdio18aU2lopWyZ4ugJ9VeDfjwdL43cliVBgBAxV9IWJQSW5e
	 84rNkfKlxu2pnHcoGSGLr/Uc6klpVYWTIqDD/yo3fCZdjdBdmI+3KRRJlnD1ph6Mf8Knl
	 VV+tZ+cRhAbe4ubTaCkUof/VQaME1xgL2D1ld7Fp2Tdm6jEd3lm+Y/XRfRbyBGGqQ32Wr
	 Fb1iToy9RwRGo4yCie9PrC5ec3KLRzDLBaQYwr2JY2Adr1jLU9P+xmK4YM+FG1Lgpmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=n0ekaZiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012067.outbound.protection.outlook.com [52.101.66.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012F1606A31D;
	Tue, 15 Dec 2026 20:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=n0ekaZiy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KygPfEXculDUyntDoF0xdjKQ2ngc+C/O0iGgiiLHfkLe7bK7IP4D7E6q710GE5ZqBVUEpEoSLiIXUPHJiEJdOb5v1LjQ1GbOBWFJtBOqJJQVXpIvYU0ECMIVeNvGQCL8yZtrbiumnxx56nlSn9ewf7MGefti0/Kaifw9LP6WhD40mj86zLvvd93kB3buTXSYAamCxq9XFnGoBDN1vh87qg8zZW4lCA8P1SrmwZ6fkUIMcUwByB4HdgmlJa3ClTMcUP7iapUOd4gRmtVxfLISab2+6zYXJog1l6qitzVYlRYlTpq+mmp6ApzVv0kiD+TGbmCArPbro33umV+yGczqEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=96B30lVUddbv5F1+0QyTfWBpuDcE2HfFh0NNsZSpC84=;
 b=bPnZ742PDcuT45SnZXc0jjQyJ1z38OL17InqQaMu0ta7Ne1w54IFb9M8/KiihzeUocR/bfd5uyl0Lsur9YWpWyOm2YDT5UvUFEiRR8Xi0TjrQYwZqLPEmhmG1DNepCyh2XMtgWjqtJoHSe5mHFB8je+rZCA+nJI3G0mhLQLfVpPkEov0S/XVNoN/9WuQetSgmD7pbXwHD/PXbYSXaXJoNyKW81A8WMtRc3KNXlpTZJfm1nq/5hlj4apBnQISkltOv/xO+mioLI5TkrqPDSaeNNq5dwOLOV2RDGEhCZDXuqcgVCukPfBfd4S2s5wAgtz1YbjproUasmGqbNfDQAvCdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=96B30lVUddbv5F1+0QyTfWBpuDcE2HfFh0NNsZSpC84=;
 b=n0ekaZiyjnYeZ6bgtYcTOzf97vAPnqRFCHv6SniyRXJk4ueR7xgjRf7VDiZm/i/AtbFvtfDqZU1w2Q2/Anx34OEKiur5t1ElF/AwrRfqqcmFjh24mO5pizCQ3CoY9WvXs8CHdj5yKT8DTRS4u/BxHHeo6Yiw6yIR/H1rDWjmlemhZZ1Eb+Sgr5sgty6Jp5KYWFkw3qQ0NGljys3jdhd92RZKKYoQrCD6K/5ya3EMpAbTbeUtEs/r2kTMzfy/5DUXULwwJRRX1GnYvI5rmurcRf9FL2gT7+2erQbImMeNyVydiJU0shEP9smlPe19dP+m7VM/5k70uxzfFD6iMks7rg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA6PR04MB11779.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:49:04 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:49:04 +0000
Date: Tue, 15 Dec 2026 15:48:56 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: ldewangan@nvidia.com, vkoul@kernel.org, Frank.Li@kernel.org,
	thierry.reding@kernel.org, rgumasta@nvidia.com,
	pkunapuli@nvidia.com, akhilrajeev@nvidia.com,
	dmaengine@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH] dmaengine: tegra186: Reserve cyclic DMA slave ID after
 descriptor allocation
Message-ID: <ayGnuNYYwMOCldmn@lizhi-Precision-Tower-5810>
References: <20261208150736.1068614-1-fuwh1120@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208150736.1068614-1-fuwh1120@163.com>
X-ClientProxiedBy: PH7P221CA0001.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:32a::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA6PR04MB11779:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0e950c23-521a-4252-b6e1-6df6a36367ce
request-id: afcbbbeb-564b-4d29-f55e-08df5aecdb49
X-MS-Office365-Filtering-Correlation-Id: afcbbbeb-564b-4d29-f55e-08df5aecdb49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|23010399003|366016|1800799024|376014|11063799006|261022105027099003|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	10jSjCAIwFTI/HmDXCN/P0TcYCcSwNNMHUO8jrlU8DugQnNk0qVea1ACxXECyzi0HKufDMRRvEuiSg6+z2ZST9UsFKC6jRoOxghngWE7ICi4eRCb48cotY+uw5/V81rVQRhak0p4JZgn2aKrEbQfoc0pQUvKR22pXxs4642YV7RHqZQqgZX9tKfR2EBklmP39yM8wUHAuFMVgld4Mx99QLk5EV58x9vEShk0aXVAGoy9pYm5DJa+S+/OzTCG5uyXxsjmzLmZgeRyrxcs80dLFSgg/4y9pTuwaxbd5c+ivtJ7L9FoxM4l+l2a4374vEnNKPk8d/4NpYH6Vj6dyicgUkPYUyGvtZY1/3W95lZ1R4UrbP01gciFK0Zha04SiqvVM4ys/XmAPL3kVTYNprnG7P3RMyN4hzex1XSSOXv0fwr9WfxOtXS7QVIQDy8HRywizeScgzeei8K3RtPz0ipTB1NwgHYHMqu9SyZ1xDaYsmi+MLdtYIbxT/lZCtO/MyEJWkXvwlMjlDaVg7tQV8WXWYndpYD/NX5dmP8ydt31AsG8DFtEVw0UOlrf2Q7wANh8T/vCFB1Dlna6a6VrPJFlePXFo5XbC2EB2X75uy0v8N7FG/r+WKXkyBFfksZPP+lfGMYdoGRncQREecVcDZxRCKsv48hF56pkJnaf/U8PWrk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(23010399003)(366016)(1800799024)(376014)(11063799006)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RtnynHV6GR/FzLYpm3zDh81uDjcll3Eryq8tkckyB3aZvLEODMK6zMK3E96P?=
 =?us-ascii?Q?wiefrhw1PIDM1fa0hqHsHU9x/s2y60/g6f50Ds6GCLYRaLwUWIOHVWQ7v5Nk?=
 =?us-ascii?Q?ug8zyI0c133+diIJOzwuNaUeqMfBEII64ckPABMRk643cdgyvqY/kG6iAQiq?=
 =?us-ascii?Q?fkd7OhG6fuUbewrIb940ez/KJO+q+3Y3OHWXhXTxIddjLFTmnI7FN4lzqhtk?=
 =?us-ascii?Q?YlloSTz+Wp7kDToOdav6/xCPUK5MaPD5S7NxXe7fSTaTWDJXnfQVZgwr2wIO?=
 =?us-ascii?Q?G3uWe/UL1Kg4MiyzKgwae7EBSetpNxyc5IY9JbEHZcArlJdvChmt1CDemwJQ?=
 =?us-ascii?Q?a+yEzzWgfGSgcapJefpSgKRRLF/VE/ZHgDv8SbTYaOyObr/lxG4c5gzSW4mW?=
 =?us-ascii?Q?nmNViQZImARsWl0qWvgbt9ZmSy99N9qWzj4kl1vk1ahos362c7L1HAA3DlZQ?=
 =?us-ascii?Q?U0T46sHH+20tjlXkSlFwVunCgIai10h8+lMKeqKHWCYHunGJ0KsVAZY9wEAI?=
 =?us-ascii?Q?RovWJI+771RyCFLPW31db3e99C2kgdUpr1luFmH4larLCufg1OzpQHlufhAg?=
 =?us-ascii?Q?esnvuhj+4IukAfflzMKPYmJ+V04L1j2Hgje3OVFrSsrJcUWhfbrU7+7DVMtW?=
 =?us-ascii?Q?fLQK+2r9X0rgkcQ3laz/ycuCrrPZXhPcveRhQNPG0leZZYT3chpUeBB9pHem?=
 =?us-ascii?Q?4e5zNPIED7CWEUdEJ+ZGQd4qN8Wp+vTxCiEDcP0XCJU6XrMZMKU2FwXjM50o?=
 =?us-ascii?Q?pm3HjyMzrofR8KO+duDPKwN85Mi73UuYDOUQPFxzVB2qR3jhesX71Ix5+uJf?=
 =?us-ascii?Q?QTd9fGB22En9prDGFNjxY3Kv/ON2IREb1iKpfF630NEgFF/H79K8IctqxfsL?=
 =?us-ascii?Q?2arhLWHIKWYzLAGb9JZ35/FHgY/cPQizIaQ7FlGR+icEkqChJa+6qKUwfnUg?=
 =?us-ascii?Q?a87zTtU0RVRvQHRovWluH+IiT6QoGsLtbQYLYJ7gtKgqsHd5rJjlWzZKF00v?=
 =?us-ascii?Q?jnvarusGpgsQaBa38JMRZvGTGVQrMH3Dm4y09Y/KLmCL2GiC13uclkEK3XKk?=
 =?us-ascii?Q?OuqzJJogy9QhCoWIgOy3J5RyK1/xilqAFTTJ3Y/3QcI2ZZKR+MHxRJdQab5J?=
 =?us-ascii?Q?febk8wCgJyj9eBYeoT3VIq4sTR+ZStia9mQVmTah21IJY8HYKMnGkTQ8pr7E?=
 =?us-ascii?Q?f/Y1Xl7fKQIM2B1ablCXS1k6y6Hxkq40kOoEQBr2GG8M+H0RztCW6mK5f7Kf?=
 =?us-ascii?Q?NzGq7SiLs9lZZOPIICbyKf4F8HQ2zd8u9DnZbSFR92Lj3EF4/Jt3bRk544YI?=
 =?us-ascii?Q?zb2IoLn9uG2rM2hK0g1ZgR4Bou+/FDgCRFP+u5zbi/f1UrCF78f/DQfhqy21?=
 =?us-ascii?Q?GZmwUFPdVtcSiwmVC5MvRxkQwX3mY88jiDVZrftKDQ3D0Hsd/8DOkAl1CfA0?=
 =?us-ascii?Q?tS+X64LU9hu8/HWjsvioJhgJ5d4+wk2Z8ta2xPHEbvk+cRsOjQTArHAQaa6b?=
 =?us-ascii?Q?CWA2/KhpbGwqYMaBd2y3VmRt+5C8XzZNDAoUwrjlnIsanec1wToynh2tdySy?=
 =?us-ascii?Q?G9SEYVlHeqgUeQlsdc1Q6TyldaRElIiUOLIBjjFqDhN3G6Hab2XIFNGAPq6y?=
 =?us-ascii?Q?l3q8eAOt77SL/cUcFYv3txpSMfmCCtdPzWldr+L9IC1T1VlJ7eHlUQsrXXAB?=
 =?us-ascii?Q?Tqtnlujzdpu8KUc5yP5pw1x0yHs9TXsb3zE56HgCzFW1HPeTVgKkWEFLr+Rl?=
 =?us-ascii?Q?VIx/C31l7pviYPDnnqvAI1aulI93H4eG/axqscptZctyHzYfTWxU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afcbbbeb-564b-4d29-f55e-08df5aecdb49
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:49:04.8503
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7cBPOrphjJc0oLD6F6m8bzTpTqGhHXlBymuFYXHeO23GJTmFARWU06EzV0fCE9wO39/nxMUmhpqqI3PBaa2/agbjzwJqTi1v2pq9EqpxayFbjHAoq/95dC8Zfb+CeMvh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11779

On Tue, Dec 08, 2026 at 11:07:36PM +0800, Wanhui Fu wrote:
> The cyclic DMA preparation path reserves a slave ID before validating
> the request and allocating the descriptor. Any of those failures leaves
> the ID reserved and prevents another preparation using it.
>
> Reserve the ID after allocation succeeds and free the descriptor if the
> reservation fails.
>
> Found it by self-developed static analysis tool and compile-test passed.
>
> Fixes: ee17028009d4 ("dmaengine: tegra: Add tegra gpcdma driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/tegra186-gpc-dma.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/tegra186-gpc-dma.c b/drivers/dma/tegra186-gpc-dma.c
> index ec12b7288b43..a90f3ffce69f 100644
> --- a/drivers/dma/tegra186-gpc-dma.c
> +++ b/drivers/dma/tegra186-gpc-dma.c
> @@ -1156,10 +1156,6 @@ tegra_dma_prep_dma_cyclic(struct dma_chan *dc, dma_addr_t buf_addr, size_t buf_l
>  		return NULL;
>  	}
>
> -	ret = tegra_dma_sid_reserve(tdc, direction);
> -	if (ret)
> -		return NULL;
> -
>  	/*
>  	 * We only support cycle transfer when buf_len is multiple of
>  	 * period_len.
> @@ -1223,6 +1219,12 @@ tegra_dma_prep_dma_cyclic(struct dma_chan *dc, dma_addr_t buf_addr, size_t buf_l
>  	dma_desc->sg_count = period_count;
>  	sg_req = dma_desc->sg_req;
>
> +	ret = tegra_dma_sid_reserve(tdc, direction);
> +	if (ret) {
> +		kfree(dma_desc);
> +		return NULL;
> +	}
> +
>  	/* Split transfer equal to period size */
>  	for (i = 0; i < period_count; i++) {
>  		mmio_seq |= get_burst_size(tdc, burst_size, slave_bw, len);
> --
> 2.25.1
>
