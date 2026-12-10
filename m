Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903213;
	b=vkPStey3oZ/pkcM+xBgE99/+K94HiyYG7KFznT409f1t0mgWUE5HapN6GR0UtzZqwTbQ
	 vyHFHjpq2PCIClbRKIOjz7gbig8h9U12aY+xrAfv4PYpE/1HC8uEHF5K0kP0CE79kX8O/
	 M6yjEQpVShUz0pD96bYtg1w2WP8FkkPpm5THmMhAqxjNI8F+RcpaSiH+uaZBSxAZqDE5B
	 8u8dqEZIXna6cUbxM6QkCfYLvrsMxBMTJiZzB+LmjE/pq83YdoVSMw8G9aBLJT5kcjC1S
	 1FgBl1F2efPKOvACHDOLdobioiu5DAU4pm8Nkm00XnvpdIMYvLWJvnwd8pprtMj4TzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903213;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=1eeXoeAiknCBbSeV6HwCgnCkjT7Sr7RyGDsF/0r2vuM=;
	b=ES4vn+kiuvrYPrIw5imr8HAYQ1c1AULJL9SE8ERXNmg8xxLFN8DCNuGN4z9ynDQ76kW4
	 9abem+Ja/ky/hHsXdvDDUMAgZ66jwiEE6a1w6rra5qEz/of9vT2g5NMnSN9R/E1lO3RUY
	 vLblcWpa8wIcnI42lXaTP4Fby2hFsTwXxERBdkLfC8i2JKZtoyV3RP8gsV5RFvOzUKAnx
	 AkRruFH+DaV7dfk0kZVX8IwB4HdBME7bIPi7pcDQO3ArhcRRX0y//g2vuDPis/1aMSsvs
	 qrZ3hjQ21QXAHT3Khv3yqX3QemQOFcS8rRTbgegAtD8yqo3O65GGC4Ma2vR8wo2AxSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FUcNcfWM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.58
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012058.outbound.protection.outlook.com [52.101.48.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC132606A31D;
	Thu, 10 Dec 2026 11:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC132606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FUcNcfWM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nk+yPAe4nxqocdB6Ie+xoTXK9GnCKDHdT2ZOH9BJK912xykGEe5g/jKdQJyVaTLguWGJTT4W+hu+GNO391X1UEH1HP5FW/6kByDlC6XJGWAJJAJrtujUvahq9Rw8FLUtjXMtu+fdODjvjM5q45gF1KCn1FlvYT7yi3F8V35yewP50VlK5VdafQ2Cp9K4Zlqr8ln+HXSrgRVoYAChC7CDQ9VbQ7Uo86NNRVfGdAhqWnYIssuE0Z/5lzhoYysREKfSgZrlNNrSJ0qwVptWx3aLtvWY4DfSpGq64a/Z69gREzL58wfuqXk55RjdNtRGF6At0JXnqvzSRmH+RLBd9+Z1vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1eeXoeAiknCBbSeV6HwCgnCkjT7Sr7RyGDsF/0r2vuM=;
 b=agbncQ95z/cYqg05OOoV6dne9N68KE77gVfRebAFR7TQV/Y3C1S4gor16RsLI8ZbWZAXQ/Zl6MtBdhVYkNY+fWeUvGRug9HDn5nOdwgfO6Hmm6BcZnL2LkqUcehFVWRDYlS6o58RBSa4tUNFEQjQO6/knjW3+Wvbnkd+WPIdPGz/8y9qwxE86daHFrRF41dwF1UCIGMWJaD4ccsDnmddgHUjnOXjZoCS1VTucl+UaAmZqI9OX/RUSE0uXSPmcNVN97FeQY1Jii/0j+AbvlPnQpx7NmmtQnw/t/0KEP9qnH+GYsKXLmMZbklWSwOTNQ3LlClXWvHc4z5zk8OQ1H9igQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1eeXoeAiknCBbSeV6HwCgnCkjT7Sr7RyGDsF/0r2vuM=;
 b=FUcNcfWMZsnIxeStctaxWmGmhvd7MmcgHfos/NAWSczAmxILM+IwTSfy5DPsYDBHUu4uUU2YtOtnYFd5OicStIO2kNbXP67jODsLnodASOmYBidOhuQymsdDiELB9uilkm0v7dfLl33xrJm3VECXcxahAMzNLWM3vNzD+3jaEj83Bzdj8hn97bpZLMdzn0aSOqzjoWuYNAspsU9XF/4+WNNcQN/05rxCuRQL18Im6NWO+unLKIkD5taxpzXmMndtqab2i6Lqiq1NmWAWjxywwvNQkIG4Jh4Nzj9V1G26UeBTo5O5MQ+bBoOPyRGvg1SYYFE5fNBcPf1Kj+dVzT0f1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA1PR12MB9467.namprd12.prod.outlook.com (2603:10b6:208:594::5)
 by SJ0PR12MB6966.namprd12.prod.outlook.com (2603:10b6:a03:449::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:46:47 +0000
Received: from IA1PR12MB9467.namprd12.prod.outlook.com
 ([fe80::9ff0:444f:902f:d537]) by IA1PR12MB9467.namprd12.prod.outlook.com
 ([fe80::9ff0:444f:902f:d537%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:46:47 +0000
Message-ID: <c6a4cf3c-e577-4a36-94d0-e782b1f85212@nvidia.com>
Date: Thu, 10 Dec 2026 17:16:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] dmaengine: tegra210-adma: Add Tegra268 support
To: Sheetal <sheetal@nvidia.com>, vkoul@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Frank.Li@kernel.org, ldewangan@nvidia.com, jonathanh@nvidia.com,
 thierry.reding@kernel.org, mkumard@nvidia.com, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261120050254.1343679-1-sheetal@nvidia.com>
Content-Language: en-US
From: Sameer Pujar <spujar@nvidia.com>
In-Reply-To: <20261120050254.1343679-1-sheetal@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5PR01CA0049.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:264::11) To IA1PR12MB9467.namprd12.prod.outlook.com
 (2603:10b6:208:594::5)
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
X-MS-TrafficTypeDiagnostic: IA1PR12MB9467:EE_|SJ0PR12MB6966:EE_
X-MS-Office365-Filtering-Correlation-Id: b3ba78d3-a363-4681-103b-08df56b3455b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vsuPYhRRCJc9OT2B1vc42kPDMEMYM3GOIPwYqS0otjC/YAUjyCViS9WyF6UWuqDBhDOAdB6VQFYEPmcyiu/d1vUEvpXKm8LiGJg1Fn8+FmSrJCZtoUH7RdUNNa7zCEngEpwa/8rY341Bxvr1Hxo+Lnmh0ubQOmbw4idkkGdOtnciPo3RDiyOHmDAQlaIoNMk6rT3GWDgo4OUAldeCfHuTMuxcwUytQjXsy3mt5ija4TuUYbnc/41jmIE3En2+6lQpUlz9hFRdBHZ9IAz7TUKZ2D1pcAVRpNCrfXbo0bFmBy7J3KQr4xjTdrkwdPmNj4A/hIvTcfAqm08e2/El8PUPMAd4NsdBYYcNG3/X2JziVgPE94P6zGiC4AYwNBgAofMz5RLvOAiGUToprQl4KHXX3/Ba6hXbEBgX/gkE6rV20r6vcUaT8W+cu0Q/1jYDnNeOkmAfpNU3D86325ucFjxk64CPZleRwxup6UA2gwsnJLT+4Bojcf7qnT2gPWIIm3H9vlAsig3ZThQhMSd5uyYC9Fz1K5U3/phbqbXuh31bEbgMXGX6yZrpV2b1rXafWhQKLpiQGsJ6tXqOHxSEv5NVyydorf27NuwrTIQveN22RaXhZyIddhJk1LTIWaAlerWt1Fo4W923vUMDpvtXU9/ekaZCK4tQbmVgiVxQNNHK6c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9467.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N1gra2NxQnBpZnBMcG03R1hvV3NpMU5FMmkyL1JlOVJMY1ZvR3hER2U4ZTUw?=
 =?utf-8?B?NDhUaFVzVGZ1UXlFZDYrVUFZaHNZU2V5T1VzazJwMk0yT2pMV3NKdHhWNDlt?=
 =?utf-8?B?dXhjenVTVFBVRUcrYWFmTVVhMmtRZzkyaldBZGNVYXpCSHNIZ3pjR3RseDE5?=
 =?utf-8?B?QXpLSmVkSUdDNU1jMDRSaE9NUjVIK3VUY2FqQ2FpNnR1Y2M3dUNNd1doaWk4?=
 =?utf-8?B?S1BwWUROSEUyZ2dxSWpnbTNHaXhOTFFjMmsyUk5KT0tmU1pwcDdjRjIzYUVB?=
 =?utf-8?B?bkVRZVRHa3pvZEFxekFMd2NSWXVnTFBYSTdsU2dlUjBKeFh6RWlEaVI3NWdI?=
 =?utf-8?B?WVRiOHNTbGpHT0xwNTZ2UzE2b0g4dWF5VWRiRlorUWVXOEJadFFXbzc1MjFL?=
 =?utf-8?B?MzdmR3ExbktEUFhnRkJVUkRZdU9BL296cXp1WjlMUlpLWUlnNzhUaWZybjky?=
 =?utf-8?B?Y3lSUTdabmxwaHk5ZXhMSXc2TXZyNFJsVEliQXVvaHE3ZVB4OG40TE1abTJJ?=
 =?utf-8?B?SEt1ZGtuc1J4TVI0blN5OEY2TkYvKzhHMWl6eGR5RFBsWmZzanpkQ3c3TjBJ?=
 =?utf-8?B?V212UzVGdTBNbE9nNUtNNStjU0dzakhzb3U1aTdZRit5eEppWG5pYkZSN25u?=
 =?utf-8?B?QUgzTzJqbzMrWnF1VzNTWjNEOXhnSFhCb0lnM0I5bGxGK2Jwemx3ejVpQlBu?=
 =?utf-8?B?WHRtUGhMRjZOU09NMHhZeXgxcFZCRjFST1FQV3NVMXRuVHZES3BERW9yVmdN?=
 =?utf-8?B?N3dscDRWOVJqanp1ZDdCdHJwWU9zaHUyTkUvM3NtQnhqK2RFMHBRNjRUSHdq?=
 =?utf-8?B?cFFUSXhyMFdDU3B5ekxSRHJLdjMrM0ZvaHNGQ0gyQlRrZlBFM1pIUXhUbEQ2?=
 =?utf-8?B?VjYrWjFVWUQ3ZXlXbHBReit6Mk9mWmtQU05neTR4cHI0amROTURHbXdLa00y?=
 =?utf-8?B?VnJrQzkxUHNnN0RCSnc5cWhSYzBhSGhxOUR0VEdzcFZXYlFsV2tHZXg3L2Vn?=
 =?utf-8?B?WG9LVjhXT0ZZcWNQcmtvVmZOcUF3M2J4Vm80RURtbWZWbTNyZVp1RHIzUWtp?=
 =?utf-8?B?K2UxaEdoeEQvMlpwT1JHRWptUGo4SDdmWHpBSXV6anRxSllBUzVnbUlmV3lo?=
 =?utf-8?B?eDFwcW5OSkxpN2VjNjgzZ2xjQmRzQ3FuWEhmc203a1lUU0xkWEVHZG16d3hK?=
 =?utf-8?B?S3VDSEMvRHVNaUtaektJeCszeTlEWEZGZWVyeVB1U3RVTGg5NmNpbjZmc2ts?=
 =?utf-8?B?YjBGRjdTcXl2Qzcva2x4Q1hScmxTcHBiQUhsVjdEbW0wYlNYR010Q2JuR1Ex?=
 =?utf-8?B?OG9oTmorc21jbXVRUWIvWE5teURaQklYQkhWT2JqN0JreW04MERTem9pNGpX?=
 =?utf-8?B?YmFKNWFaektTM05aZG56NGhoNzFVN010NVgzVmdJblJVSVNvc1hGUVlTaDBV?=
 =?utf-8?B?VHVoTitRK21ONWc0U0ZEdzRlQmQ1UmRKcC9uWFdHODZUeFJxSUI2T3ExS3Js?=
 =?utf-8?B?b0NLSDNVc3BGVDF2SjZXUXNSKzdPOElXbUxWeDFNSFgrRkd4YitEdzBvTUVU?=
 =?utf-8?B?UkdmTTNUb2lubExjaURpR2dBbTlPcWlvMU92aWtQKzk5alhjREF3cGFVdC9B?=
 =?utf-8?B?OFUzS1ZVYWZZYWZFaFRoQWY3Q011Vk1id3BndExHMExjNkFtWEtsL2wrZ0ZF?=
 =?utf-8?B?TmJtUW5SWm9jYjNsY2xXQUxkUTA1Q3hUUzFPL011Z0Ezd0JKcGNqY0FuM1Nl?=
 =?utf-8?B?d2VJQTJBaDl4Kzg3QWVmcnhWUk5KSVVGRjVSZVhsUFNua1BpcitJcW5MdzQz?=
 =?utf-8?B?MENTUWVUbjVoZ3hXV3ArcHF6ZTEvSTZTNkE2aXA0dWUyVEFEWm0rbk13V0tp?=
 =?utf-8?B?TVR2U3F6L3Bwd3NHOWEvUmlUbWFSZG1qNW15MjlVSEhOVUhZU096ek16UUpP?=
 =?utf-8?B?MVpwckhrOVNUOGlmQ1VudnFsUjQwYkFwVUVRM21sbTFjWTdiSHlaU2NWaEgx?=
 =?utf-8?B?aXowQnNnSUs0YTcyK1dEd0NWMERBa0xsaXR3V1dvWnN4YjlzYkw5SDB5TExL?=
 =?utf-8?B?TG03cUpjdHRiTW5tR1JneUFZTStwOFBDVlVJK1Y2d1ljdS9FclltVjZlZ0lz?=
 =?utf-8?B?RU5ieUp0N1NzeVp6UGpVMUNteitnTDBzMlRLbjdHZ1NmdjRxbGY3VWxKMG5l?=
 =?utf-8?B?cmsyWnE0YXkxRGZNY0xaMTBSUjVaMnJ4Nno3aEJuN0FkZUs3bk0rUHZqOFQz?=
 =?utf-8?B?ajB5dE85M0pSRE80TTdxTk41U2pEOVNxSEpJaE9PZ25hM0NiSXBGOURHcG9W?=
 =?utf-8?B?alBlZFE1N1JHakFLSkJjTHhzSEJMdlpxRSsrclUzWHp4S25qSnpkUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3ba78d3-a363-4681-103b-08df56b3455b
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9467.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:46:47.4839
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: due5r366ddU0oh5fWaTJGqciSAO+5we06b5D+cw79PJLtCpL4UuPKBUygDSxRuVu8GNEpzGngXTeCo1UO4rO1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6966



On 20-11-2026 10:32, Sheetal wrote:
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
>    address the review comment by Frank Li.
> 
> Anupama Kunkulagunta (2):
>    dt-bindings: dma: nvidia,tegra210-adma: Add Tegra268 support
>    dmaengine: tegra210-adma: Add Tegra268 support
> 
> Sheetal (1):
>    dmaengine: tegra210-adma: Make Tegra264 FIFO size explicit
> 
>   .../bindings/dma/nvidia,tegra210-adma.yaml    | 13 ++++
>   drivers/dma/tegra210-adma.c                   | 72 +++++++++++++++----
>   2 files changed, 73 insertions(+), 12 deletions(-)
> 


Reviewed-by: Sameer Pujar <spujar@nvidia.com>
