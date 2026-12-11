Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997010;
	b=b8X2LyDT+ICxBFVJAOSJ7IGZg+zu7BqUQsbTy9meeXH0uDVflImsVATHhuTBkdfmOaVp
	 pw4Xs2bN6lF/IWlnGrXEhryjJyEq6f+4Xq0+LaBd4e+oN4CmTnP8DtYWR5NK7wL0/VKzI
	 wMI/jPZD0j9XONhQZQgi6tlePh3aO3NcjjLeVPNKuY+qDJUyfIX7bo7ROicvFhLyEf1MW
	 5zfeUWTfI+BSIQAo7q+ZSyOna6iBa87VnzoCvvlJym7Af3jH74rPvDjQuegwzA9r8ERCA
	 j9jk85viIe0CQFr8+48NHUFmeFANCaoVXL/W0ZWLkDhkG/F9VfN6m4JDQCz0EHrZBMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997010;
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
	bh=qMSMkc8PFKe+yBvsRYtyB6qyLXl/u+ReXv1iQsA3ubs=;
	b=38ixlo8+2lRnS5EveWIE/8QISKajKD+X4Qf9eJvV+hJQYcVZ5SkYCWqvAhwjJcu+Oeov
	 bStZTinEVbEQKThlF2qXQRDg8ER978qN0MEzEEOSYvlIIKlOMgZIHSwFgiHYJNXfJv62a
	 c0764q+A8gwEm+J7U2Fbtghae4K/JkaOrVTp0WCge5qaPoyO9v46Sk5HeHl5Gs7oa1thu
	 xAyoShXB+h8hRYj3u5TNKzeoZdA7KYrbLloY9bzSNQwnqU77wsGpwesXT4UBdndmvUnmT
	 k5SxSa11/WMb0HyooSZ/lRkMOEJjQbkqc+K5M4XYTaSAViSUDTmnu5GeGUbVceii9Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q6e87tJx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.15
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013015.outbound.protection.outlook.com [40.107.201.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50451606A32D;
	Fri, 11 Dec 2026 13:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50451606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q6e87tJx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NNRYK7dZ4KBl3VeXyf/Ryos3Ksgj70z+DrZA95R4+CVzUC7YdckNUdCAhTpuGoYhZMJT0H0etNto3cMwaoS4FF78EN/clYrKwjSFdLG9K5y5VjkXQq0LcH6fotNKA6YTHbFGFVyhIU3pwCkPOMqyDaU8wC5sxPhIJXUPMNiYDd3WHnSdG80muDz7PUfvYFp08Hqtu7HGCmnJi7KvNqs5OG3uTto1i9cBg+2nh2Z9xFv3rUNmiIFQHeSzkZvkdbPQV2nm4mjbt8XVm0UpIjjRsWa4rdxVgvtPlxnKZ13eVCeMAMxDBb/1DybxuJea5EO4YUuZ6kOua5xkfVB9vu47VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qMSMkc8PFKe+yBvsRYtyB6qyLXl/u+ReXv1iQsA3ubs=;
 b=pIZY7OwItQxVV57+oEXHD+WMW5YK0aMUz+prgT34oAGVtrvBfYtnjZYxfXkrK7Kg0iCIEL244G1QOrgzAB2JgQgfRSQC/DFAWXOqSckypi6EVVxWf7ZNPbLDT7L5uUkrl1hh1TKvhhuJQWMSkbgUjTO0coB97wcDtIr9qiAZ7Lf3+AsaVNeUDAyLnoovhw7k+r6qf8ufymgBVNVCAmRGPNwGsWQ+HJWVON7FPkF1woHGXbT5RJli7RZ1YwvJnbpyKxMhZvVHvqBFV0XEt/27Vn1HZx+c1bayFyRtZoKvukfMvuZbkVARKCYX12g/erPuRd3Ds+oKW1SOBGirr/QUcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qMSMkc8PFKe+yBvsRYtyB6qyLXl/u+ReXv1iQsA3ubs=;
 b=Q6e87tJx48Nynah4kVARXeSjIB4DZndf0+q2YGec4u1LLjvSKcQsKoeNBcPd+WKcgP44q16QT4e3fAn41TlTp/PgIhaHayvhCdfxQwY9M7A2rUqvIHqidld4LnxroDKvcXTF724Ekuf+6duuurKxC1KOzkGhufzaNviPvxxyjF/ifU6mtK5YFlbwhjy+p31tg15yivW64GszYUNVfUuJsdihwAmy8EXOGRRKmig/lgH4DbvncIrxB1E9mouPq4ZwEDBPrs2LB+luyquMrVdYRiKMItImH35VoAxvK6QTV1z7iOhZKi7iBejRpWdUrVaHD7tE10t/VaXqB3l4ZiKuHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH8PR12MB7110.namprd12.prod.outlook.com (2603:10b6:510:22e::11)
 by PH8PR12MB8607.namprd12.prod.outlook.com (2603:10b6:510:1cf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 13:50:06 +0000
Received: from PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740]) by PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 13:50:06 +0000
Message-ID: <b8a388e2-cf41-464c-83ba-9b6dafee1352@nvidia.com>
Date: Fri, 11 Dec 2026 13:49:58 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] usb: Add support for Tegra238 and device support
 for Tegra264
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Nagarjuna Kristam <nkristam@nvidia.com>, JC Kuo <jckuo@nvidia.com>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Thierry Reding <thierry.reding@gmail.com>, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org,
 Thierry Reding <treding@nvidia.com>, Wayne Chang <waynec@nvidia.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
From: Jon Hunter <jonathanh@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MM0P280CA0078.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::13) To PH8PR12MB7110.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7110:EE_|PH8PR12MB8607:EE_
X-MS-Office365-Filtering-Correlation-Id: fc33c14c-312c-4d1e-f4ac-08df578da98a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|10070799003|1800799024|366016|23010399003|11063799006|56012099006|18002099003|22082099003|10067099003|261021135927099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nRWeVsf7AHozy0Ru2lSSEKAzzDT8138O6YZ02No/S+6Bsii4OAX5Og5XOBIQKL2+fqd2i2dHYoNb8G5XJgzQosOQfApXXlGLi3VNVQQzj56TE1SYN6FUhTiv+BkTFyfRNLt7z38sHfH6OJ2pVFc/KMPMVhp7bvHFwcGZjxfRIdSOPCgw9bVj4WOkMTfsWwc5iSxfR23ZjyyGNaHN/3e4RtlTiSeAVlBC2LiY/rcEkm7gnAPRMBlTAInie2jeJi0zuhznftsiVWFCgRwpXo1RKjrRRzUNtxAueI04a9lB4qDgaLQvGkLFWy+TvqZ1jMPM+cBg4xMq4FeUpHjYYIhA1JTTPnRYc6tAqmSROvXXj+HI9OH1pUBuvN6vNimlxbMOVDqgg2tYiS1d/1EKlu+oyvD/S70V7K6iLUiS+M2fr5tl70tJ2UvFVsQ+XBbAoielCr+RBW9jiQvy3gghErrmdz3BUVkH5lbIt3oiTpIn53IcQ3ndOGru0fmbEzuPpJMZ6ASkzQgcJM5YsHF3lA7VMFfaUv/T1sy64oEUJEDktFWwIEtkjDPTeAKzJ969kL5uyGPsYHneg1366V52CN7IrWbCexVUEZ0W/vtf/3CNwgao9IwFyVoBPuqazYBYu0UByhVahh3e9TEoHKCqXLgDzXatrp0a7gsyxa2ztjPlibI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7110.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261021135927099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dzVpaDd2WElhRkJyblBWbStIS05GZHF5Ky9odTJTVHpNVTUxWEJoMXl1bFpp?=
 =?utf-8?B?Tld0cHZPRlF0ZUwvTnU1UVZraXJFV0x0VzhNN1A0WERvWkh2ZUFEY3lCSm5W?=
 =?utf-8?B?cmhZRkFWVnBrQzNhemNEWnJvVFF0clF2WWYvYnFjWHptWU9sZHR2ZXo5VWxv?=
 =?utf-8?B?Znc1aHpGVFdUMnRNNDYyZlRNZ0dBRWNMS2FUN2NXcWluWlR4ZlpMS3lZUzFX?=
 =?utf-8?B?MXpNTGxXL3NqSmxXMGd5UEgyem5rMEd3ZmhjamZhWGdwQytxYU96UHBIUTB6?=
 =?utf-8?B?SC9QV3hja3JIaWdaeHk0b05adG1FSjRLRWREMFRRY1RsMWY5TzhBN3VubTN2?=
 =?utf-8?B?MUMvd3pRbC9SYjNvaUlUMUZOQWE5NjFwazhvc0hUdHgyS01OakM5YStsUi9T?=
 =?utf-8?B?dUtxWGtRMUY2Y3Y0c21ZOCtETzhPaXhCRCtwUW1ZQ3ZMNDZCaUNOSlZ1RFdT?=
 =?utf-8?B?bDJRUDN4MDYva3krb0RoRHMrU3dPNWttSStRM3prR0draFBZdjlZa3hFZEdJ?=
 =?utf-8?B?ZXpTVlBTMUlEMGVUUlpqNjA3RUpzTkluUFdZbmkvQnkzY2s2TkpGbHN1dzBk?=
 =?utf-8?B?T1ovWDlXd05BamNxdFdqdFBOMkVmb1NqM3I2WTdEcFhDSkt3a1ZCQ3hoWkhB?=
 =?utf-8?B?Wk5zcEpmaFNpY2xkRlFsb281U2FFMWZsbmM4TFV0RVR5RE44cXZNSXlweEoz?=
 =?utf-8?B?Z0ZvUDh4bXlLU0lDcGNsMFdVNWlyaXh3RDl2b1BOazFidGJyOHNOcTFkVEZJ?=
 =?utf-8?B?YkpPOGN5a2N5TUxVMTdTVEZGVDdZdjFnY1JuVXc0RjlVY2htSVFiK3FSYTBK?=
 =?utf-8?B?a1hKOW9sb29WNmhRclJVeFpCUGEySUFFaFFDMjJPUy9hcDF6NCt0WmxxcFky?=
 =?utf-8?B?dkhEVmhQdTZRVkNVS2NhKzF3c3ppci9kY24rb1FqUVo1NEVPUHpMZWMwSTYz?=
 =?utf-8?B?blNMUHY5VlF2a3VDK2t3czJOUURsdnNDTFRRTTJ1NnhTSFBSYXVpVW55Wk9k?=
 =?utf-8?B?QVAvckZRSFlqNVhTanJHd0ZIeXR2QTIzc0lzY1RlNzJHUU5YNTVZL1NEZnlo?=
 =?utf-8?B?aTYzaXU3M3JFYTMxb3BwRkc3elBmY3E3Wjc3V2Z3dW43VWxpaVE3dFprRzd1?=
 =?utf-8?B?MkpaTDh2bjNxMjBrdEk3SVNXQllvZUV1Z2pONlhYRFl1M3QwMERDQU5wR05m?=
 =?utf-8?B?ZXdiaTBKSUMvOGxtaytVc2J3V2hNQ3d6UVo4SFRteU04TGVDN2t5OEJwYitx?=
 =?utf-8?B?VlE3bGZjRVQwcFRiakZCUk9JWEFtb2tiWk1YcGg5ZTlaakFPT1IxWEQyeTBk?=
 =?utf-8?B?YkMzMDhTYWs1WkZwQkJvd1ZONHdUYVlIK0RLTFNnSE5aT3ZPbVFYcmhLMXJl?=
 =?utf-8?B?clVUNXZTSmx5TjN2dVFPWXhFd203R3FiTWxLUUFlU2NzNHF0cmhKVS90QTJy?=
 =?utf-8?B?Rzg1dzBZeEJhaHhCbzBMY1BzWExDOWRqQVNnM2x5c0VLSVlvcTNBbGo4eWM0?=
 =?utf-8?B?OWtuZ25WamlYQ0M1RHU2cWpaS2Y1Y1NQRWhySlhFamtTdUdHMDc3MzhKV0xu?=
 =?utf-8?B?TjhPODV6YVREWVRnYThJVG96OUh5MG1FWGZrTUtQREUxU29UczRRKzN4RzNa?=
 =?utf-8?B?VVRBbzVoN1BqSFFFVGNpRWZRcFp5Wlo4YkZPMEFzWG1JWk9aeTM3Zkdacmdz?=
 =?utf-8?B?T0JWdDBvbWRHa2pHcTlUS24xbXdqZ295SGNJcXBsVFZ3WlVCdnJHNFZ1SURH?=
 =?utf-8?B?UGRHYjg1Qi9jQzRscHhiTHNIaTdpUTB6RXQvL01yUUkxZnZyWmVxclRiNUwy?=
 =?utf-8?B?SkZYUm5BZ0ZjUHd1eFhOVEI3b3JDMzh5Z1NUY2xYUW9lQlJhNVp4WnVqZUdZ?=
 =?utf-8?B?WUJuQVovbmExSWpBRUlIbnF6NUkwbTZpRXRQenVrWWlhUkxuYUx2T1ZRbTJv?=
 =?utf-8?B?ajdabzdYVkU2VC9wemppS2xHeTRJWS9lZUQvRG5VQXo1MmMwbkdMWVVlQXVR?=
 =?utf-8?B?NzdhdHpDRytycDBZZ21PdXlIcU80Q1JUQ0xmVjJlN08zQnVRKyswSWVMQ294?=
 =?utf-8?B?QTFPalVtZlZFZi9xVkVIMFNWampxdFZQZGhxeTJnNk1lQ2VyQUFocU92dFNw?=
 =?utf-8?B?S0kzRnU5eUVHb1Q5elhVZmdhaTkxQWtKWGlFUEQ2NittSFpRVGtSNXo1Y3dk?=
 =?utf-8?B?UGdhc211cVROSkc1aW85b3pQYUJNRDhnV295V0RZYWE5UlpMQ2lCZU5peWNn?=
 =?utf-8?B?YTh5UHF6VlBxZjFOczF3Mkk4cjAwYU9pcmtsTHZWME1KancwTmp4UE1kaUlj?=
 =?utf-8?B?NEphRzU0TUV4SXJQMTlYYmFFdk40bE1DWXppN21zZG43dStQK21NMFBVODU5?=
 =?utf-8?Q?mTQLqNAqvMW6NgIuv2VIctVxK62u0GNmw45SCVyG7yXCI?=
X-MS-Exchange-AntiSpam-MessageData-1: xXhsGHXYjGxuaw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc33c14c-312c-4d1e-f4ac-08df578da98a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7110.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:50:05.8742
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JwepbiWORTUnjry5fiVEYEn96LJlvYqMz4dbsMiM893LAbMIuB+FZAqdZU81Oxwq7uck7A2kO7Cko6BD05FOug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB8607


On 08/12/2026 13:52, Jon Hunter wrote:
> Add USB device and host support for the Tegra238 device and add
> USB device support for the Tegra264 device. USB host support for
> Tegra264 is already present in the base tree.
> 
> The series adds the necessary device-tree binding updates for these
> devices and adds the SoC data to the USB drivers. For the Tegra264 USB
> device, the register offsets and default settings differ from previous
> generations and so the driver has been updated accordingly.
> 
> The series also fixes CNT65 register programming and preserves runtime
> PM state across system suspend in the Tegra XUDC driver, and replaces an
> unintended comma with a semicolon in the Tegra XHCI driver.
> 
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>


I have reviewed the report from sashiko [0] and posted a fix for shared
resets here [1]. Technically, this is needed for all shared resets and
not just those being added in this series. Hence, I have posted this
independently of this. There is another medium warning from sashiko and
that one looks like a pre-existing issue in the probe clean-up. We
should fix that and I have a patch, but I can send that later if
everyone is OK with this series.

Jon


[0]
https://sashiko.dev/#/patchset/20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com
[1]
https://lore.kernel.org/linux-tegra/d788cb9fe829a07410c2e8867aeafe2993dfdfeb.camel@pengutronix.de/T/#t

-- 
nvpublic

