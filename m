Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035078;
	b=ihnrhz9CfftZlVzPBQONZk+UQGvwCSoRo8jHklpwaOnGfNLJbx4HRuFzUOgzLb+MjjRo
	 RUDvz3z/l9SvwRzdw9C1D0cGf+PhVbqhjXYTWPY3yQksUxkjfuO9F5qxj1j0wdDuxWJw5
	 LgS+UNZmJVMisYXOmpFtxzTIICMdrkBlyujqeDrQK0I7zsTFwdBtcuCILZw+0QdawnwMI
	 leV8LvaqReowTMQHV4lXiGpvr/y8RbTBsU7sBG139YOqZc8+ELkpmubvxp43RT6WAKJMu
	 4o88bmKwym2ogMxx33yPWvV9GhEXx81DQ+RWW03e5oh2PpC1GDadwBUBE+zcUeafc0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035078;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Gxp0i8TVprAqQgeas8CtY+p9jsmPwJcmCRKmPHIwLuw=;
	b=U1sjYpsDCcDKcUxG/ej0KDVzUxvFuStwY4xe+K2BLXdRNIjRVFOsGr6Yl2zj6jn6Rw9q
	 63ttk/ws2qZwhB4IT0b+zB6gz2rH2pNGk9lfRvPkpaEhsTDl6wwTGEvkwxjWnTSolF+sH
	 ltNIhEo+ZMhQRAg6eUsNlJyI8c7pmcCoK473XTpkGXneB1Kc16JG0iOFhTQfER3Czy943
	 9Lqi2RCMCxGPesu7nDttneCCNshIKJrTnYToVUXZuLSJj1g96piX95Ke7XgP81a3k6JR9
	 Ad1/tb+/qBdmsKOmRRE4UVf1sGJ32Afr0EdpcNMeMyDVUZ6OtMzrnU9qqI7UIHt65aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=flFp8tvT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.33
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010033.outbound.protection.outlook.com [52.101.201.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00420606A31C;
	Mon, 30 Nov 2026 10:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00420606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=flFp8tvT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zIsuKmjEs7UC4+/AWSxzLHQL7RdRDIntaAXfmNSmf2UrF0Yg5Jmyww69oS+DFq51+PLpJ2WxKZx+aMT0GS43SB/pHQQZUmzWEEEDN2V9Z+NHkdCSHJWIM4K5W5Rn8vnNMTy7QZYr8EzKBunZyqq03BiSONaSHnQ8BtN+9V3THK1W4MpRx7gT+qtYdecKv6CwQcgmn/tsRhQSPBGVUUX6Ybe03yyr0HQgXQDXQVTzpMDaKe2nzwNlCfLP5VPjE5Fv4q9NSSe3nxu9ZJsi4QCVX/O6cpTnfN0TcfHQj7+ZTSNeLWIpJ+hbdIeaPxAWdMQyJdw6Ac6yrI1/IXCKlHEwIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gxp0i8TVprAqQgeas8CtY+p9jsmPwJcmCRKmPHIwLuw=;
 b=J58/xFej0RQD5OAOQxh3b8kyGtI5d2K4g9WffeF/usyXAbvN+nPLX9V3b7dMBpLiaCVElzkyHG0rQjdn0D+Gsgw7TnntB61Byx8V1haEbEYSMJdRdOsAeQrPmCoCaq7Hp5/a8kSKrram09UdMXR41ycVF2STGHF1N/sq6ORrhD6hWN45eyf2xo1aB9e6mVI/D7ysZFNiLjDwl8WOV1tMa3my1N55rXhQyYcBJnTBY8O1kvhiIm7Xdp9024I3I0kn37by7tztnhSO0i/VZBELQDSwTde6QVRZmW1oIqFvmsY/P7z2/ZFJMBT2UMABxi8n7c3BgD3zTp3oq62/HEo1TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gxp0i8TVprAqQgeas8CtY+p9jsmPwJcmCRKmPHIwLuw=;
 b=flFp8tvTWONiraJ8BoafjYMnjhFFMvt2aAh66eoraJud0ka+rtHZavLVaQ3ZO4UtLcCt0ZHa9gMUdo3K0DAv/MrJugfZk/mitnybyFrW5lWHPmlOxWo1X/4Oossx1kFD7n+hby76SWjd0+0jf9rua2LpPWzVSAikHuVjOK571yny3LWzPl6kThn6lkt9cDlYV6ilCbw/eC5V/CPAwgZIdmCLIKM+ZjuD1nOka+c4tb4gODddfEr6iTEsrSt3VrqPXxIDwE/uRfgcbf0bJQeN3YjWUDfIMXor4f0fyXIOLJ7O8DtmZFvNMA4429VI9d3urznS/fET3jiOlUtBim+D6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH8PR12MB7110.namprd12.prod.outlook.com (2603:10b6:510:22e::11)
 by IA0PR12MB8088.namprd12.prod.outlook.com (2603:10b6:208:409::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 10:37:53 +0000
Received: from PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740]) by PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740%6]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 10:37:53 +0000
Message-ID: <9d1ac627-16ca-447a-9a1e-80480b2fdc7f@nvidia.com>
Date: Mon, 30 Nov 2026 10:37:44 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] dmaengine: tegra210-adma: Add Tegra268 support
To: Sheetal <sheetal@nvidia.com>, vkoul@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Frank.Li@kernel.org, ldewangan@nvidia.com, thierry.reding@kernel.org,
 mkumard@nvidia.com, spujar@nvidia.com, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261120050254.1343679-1-sheetal@nvidia.com>
From: Jon Hunter <jonathanh@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261120050254.1343679-1-sheetal@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR5P281CA0031.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f3::7) To PH8PR12MB7110.namprd12.prod.outlook.com
 (2603:10b6:510:22e::11)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR12MB7110:EE_|IA0PR12MB8088:EE_
X-MS-Office365-Filtering-Correlation-Id: f683dff2-9d55-4096-040b-08df4ecdfb0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	xpO4eEJRWLsQYlsKkl2X8ZO6LoqagMYjvQ/YZY/xMvm0jmhM0yHw1qvH/lMlNwKSZJT3J51DMO/ZYTmXHGQshEnql2JvViiyeksVK8OPFZevp56goRJuWHV6RIRgHogaO1l4Xk+LKzYaMb1b8dH1HlSi0fyBZUG/mJaCKTwFGFOytE7CZpgQeJ4oMVNejeKhRfWThPf0U/ECrlGyocK1I59yP6K+fjxyl9JoLQi4nnmb+rgdAbzOe5WUsp10rPSoqJ1+Z7Yy//i236tyWSk8jdRTSij5lWazw2g0yjx9umVFZeFJYZdbcBslJPY5T+Fdg43dIUSjr0aO3+o3dzlR9d7+rWd66HJYRU0a2smqL9A14Gu5s7dAnsHKX6wXLnvwSIuds2AZadwtCoZu7Rc0VWtiOzAXVAkgXXoqdmdnzTvmZwwMapCw8GpBy3MH4m7TT67JUyxM8CYXC3hO2/5Pp38nU3X0Q/lcldLMpOQZz74tTz1crWghuPZ7/HEyLpEI+EJWSNu+lxXWxAAebaDG2UZbdJDBH88rnA5jNG7A4FOoidoILnMDHKiZhtE9CdMri3nVy06iTwPKt3n9tju+VlwJ9ArYr2JI8sPLDfabSxUPrXv4OWy8P7SmuKDk0VAt6CWcF9d+vdVsW1zB2jA7ObrJsQ3gamQ/HFIWXFkneNo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7110.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUt4QmE5Y3ljdm9iSHpyYnA5TklRMnFDcEhaNkpWV2h5dU5kbzNWSUFyN2l6?=
 =?utf-8?B?a0RiUVRsVGR0THBWVXVDOXdkUzYwMXY0dnhyNE1FbnQ5RUtUcWhtVEJFTUlm?=
 =?utf-8?B?OHpjZDFid1RFYW5UTk5lN3ljZHRDMTBPRXpvVWVuWnZTR0dPNlgwMUZOMWpI?=
 =?utf-8?B?UFNoR1NBSllhY0ppNlZiV1dkWUF1aHovbGxXZVo2YWh5Qi9FWi9sQTErRDF3?=
 =?utf-8?B?QTU1SlZkMVM3Y0pJNlM1dGU1ZWF3Sm16YUpqaE9TdGk0YittejhDYXFNSDZ1?=
 =?utf-8?B?Yi9icEg2MExEM25VRUx1TG1GVFFDUDNRVGhqd2swY1pHQUIvNmVFeC94TTZs?=
 =?utf-8?B?Yy93cklUeHkzUWZmRnFieUxWZHRHd25jN0ZwSU95UTBoWGNxd2k4STB2WmRw?=
 =?utf-8?B?OVRoNmVlVWhYVFVZMGFNZ3dHcCtzR1hsWkszQ0w0QVlHSzNjNnJSZUZ6TCtu?=
 =?utf-8?B?ZTFRZDhOa25md1JGWTRWWnVydCtGMTZBWjk3RDFHb1Mza25ZTUJ4T1orRDBp?=
 =?utf-8?B?aG9qeFdmL0g2T2xjSm9WMTkrVVhnWVZYaEpxLzU4bHoxaStIeHNaVjBnVEQz?=
 =?utf-8?B?djlTQ1pqdHlrSTB5OUd5Q2JkK2t3QThDNVRQN0Y5aWx6SmVYbEU3Nmx0VmEw?=
 =?utf-8?B?ZGwzNDFncnoreXVKQ0FBakdDQ0pNaVU2SFpmd01jVU1OZ3YrdDZYdTJXWHFr?=
 =?utf-8?B?bjl5dFJJbTg1NGlYSC9uOFdkTVlBbjQ2WURMVmNZdks0U0JCc0RzYnBuS0pT?=
 =?utf-8?B?REtIVmlnUDRMZzJmOWxyMEs1T25UOVlqSE8vM1Y4eDAzOVFEWi9FU2k1TEho?=
 =?utf-8?B?VkFGa2xMa1dIYjRTNEZHYkVZZE43U1dTVFBLL21zbUY0cU1qM3QwWlRYT1lH?=
 =?utf-8?B?SC9KUncvLzd3TVVVa21EMDZDa1kyOVhuRlRKbHZqNExzVjYzU1I2NHM2Nkwv?=
 =?utf-8?B?cjMrSHE3elJJYm5BRDBURjZjbkg4dUwwTjk3MEpGRFd5Ykl0ZFlqZXBOaU5z?=
 =?utf-8?B?R0Z5ZmNWbVJQRWdTVWJIcUhNOERBalNhdmlkdnpNZFFBUXdZc3NrUzJHYTRR?=
 =?utf-8?B?d2pvZ05kRzNNMy9SSjFzUzMvT0U3WXR1VDEwRWJMeUpnRkV3M21hcjI4SXJX?=
 =?utf-8?B?eDJWUG1RbUx4NlVqM1E2MnI3UnRJWUFrUC84SkM5N3M1emROVlVtS2JPK1lC?=
 =?utf-8?B?eUJRMC9lQWtlUFhHRGVabllVWHhSVmdLNSs5YW5hQ3ZvNkdxaGpxMWRDVld3?=
 =?utf-8?B?bFJKWFdDYUQ3dVpsWkRmVThKcndEQjRjczIzMzZMeFJVOTFxU2xveGpUcVFX?=
 =?utf-8?B?SEdTbXlveHFnemNSa1Y2NWpCNmt2MXUvRjZJTzA2eTNNOWtHb09aZ1FGYWpB?=
 =?utf-8?B?NXFva21pMVZBK05FSXFIeVBFMytpUTVJYnh3dlNsNTA4SGxRNVR2eW9BVWJD?=
 =?utf-8?B?cFhtYXVPbkEvcEpDeW42RmVKYytBMTlWcGNSRWRoQVpSTVZGeXVPR3oycmgr?=
 =?utf-8?B?aVFvWEVMN2c1bnRLTU11aXRXWllxSzNhVzZhenU0SDVGamJoczdJbjF5WDJ5?=
 =?utf-8?B?QWpHUDgvbEk0TDVoWkh3TU5LcWJzSm1JSldmdUpHbWw3eit4RndueW1TaG52?=
 =?utf-8?B?YllMTEZUZUxlVHhLcUdQUmprOWJ5dmVKZDh1QzZqZE1xRFF2ZFFWZVoyVVB0?=
 =?utf-8?B?YmF1R1paWDZqQ09HQkhEcWVFMUJFM1NvdDhvR3VPd1VIQnZJYUtCR2cyOUNR?=
 =?utf-8?B?MUVQNGprYzA3RnVyY1UwbTFXVnNLZENxQWtxRjZrL01VSk1iMnBNZ0puVENN?=
 =?utf-8?B?VlhNeGZwS0NmMkphVjFlUHpGcjVjQVNwclFmQmxWQjRNZS9FbU1ja3ljZHE0?=
 =?utf-8?B?RmhLOERrenNSZVR3eVQrUVFwdnZWUG5Hd25YZHVNUUwzektOMWR5dEQ3YVhR?=
 =?utf-8?B?ZnBQKzBZNnhyRzBaQ3JGREowZnRaSTNOenBkdEpRMjR6KzRLMzNSdkJXcWhT?=
 =?utf-8?B?MExnWURvS3hLaXJ2YjU5bmVWT1E0R3JhSGdnRDRvSlBVeE93dHFGTTl5STFV?=
 =?utf-8?B?TzUyUVpkWTRiYm53Q3lnMUIrTjJpUjk3d25mKzBBNjY4SmdDeFE0ZHVBbXI1?=
 =?utf-8?B?ZFMvRnkyWWVXUmgvKzdVRnVyOXArY3pBNU1wbnZSc2hMM3o2VmVnUnVXUDBO?=
 =?utf-8?B?UEV1aTVlbmVGZjF6aURqdUxDdDNra2J4VjhhK1g4cmU4ZXBYMWVHWm9TcTdJ?=
 =?utf-8?B?VTFrRTJXUzhzQjd1Zit2UFlDNWNUNlBMSE04L0dtTDRuNFVDdUN0ZEIydUR5?=
 =?utf-8?B?TW03eE5VaWFYSjFLMFdyWVVPVnNNSThCNk1ocCt2YmlyUjc0UXB0cmJudThh?=
 =?utf-8?Q?Pp22/Fa1giKFRHvi5Sd3AJo7lAf+ZxxjYFhBfs/1Wa56Z?=
X-MS-Exchange-AntiSpam-MessageData-1: bPM6xe9wD594pQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f683dff2-9d55-4096-040b-08df4ecdfb0c
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7110.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:37:53.3961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SQlUI+UuYDAI3GclisAwOEMXYzy40hkMNp9GAjB+EBM0T5cj7LWtyZwVSlExcnMjOYve8PVUpKxRjFlluMByvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8088


On 20/11/2026 05:02, Sheetal wrote:
> Tegra268 reuses the Tegra264 ADMA register layout but has ten DMA
> channels, five request IDs, six pages and a different uniform FIFO size.
> Add its binding and SoC data, and derive the shared page configuration
> masks from these limits.
> 
> Make the Tegra264 FIFO size explicit first so Tegra268 can select its
> FIFO size without changing the existing devices' FIFO programming.
> 
> Changes in v2:
> - Retain the explicit Tegra264 sreq_index_offset initializer to
>   address the review comment by Frank Li.
> 
> Anupama Kunkulagunta (2):
>   dt-bindings: dma: nvidia,tegra210-adma: Add Tegra268 support
>   dmaengine: tegra210-adma: Add Tegra268 support
> 
> Sheetal (1):
>   dmaengine: tegra210-adma: Make Tegra264 FIFO size explicit
> 
>  .../bindings/dma/nvidia,tegra210-adma.yaml    | 13 ++++
>  drivers/dma/tegra210-adma.c                   | 72 +++++++++++++++----
>  2 files changed, 73 insertions(+), 12 deletions(-)
> 

For the series ...

Reviewed-by: Jon Hunter <jonathanh@nvidia.com>

Thanks
Jon

-- 
nvpublic

