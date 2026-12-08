Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796758618;
	b=4CVzNa7SqLFhj/YrDU97WBtn6mMgs5o+4VJ2aDb1M6RBckvqFKEdvNSZakrV0fVUGCAI
	 Pxr0zmUwzZJcU9rzgHx/tpVuRFz/gvk9XAzlydQmFbmGd+i+rKuyIVvfLXmPXZMYKiJpj
	 ai+E8Cf1BgKFh3Q6UF1poL6VCCB2wUcxx06cKBZTiD27/WC2YzFJ84DUZc4hlDnXLix7P
	 UGx7rsugIsVVJeNEvXHm7WN1CXQOQZ+wv7xx3McLVMWUlzUCwSIYMQvslrdPBcOgiWo6M
	 Qxoc8PFFZ7bLAGYV7u3LdNbQ+QrJ+sXW/Gp/DQ5/lealTd2iVlGCZZne/u06KwrqSsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758618;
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
	bh=oIX+dKJb30otq58lbctJV4zpkl6a8IIfA98M8Hc73eA=;
	b=M7LvlkMii5ZriuJTPBamsEbWb8A02Z2YpWS85EQKGeqGalCVk6EbotA1u/GjVizRZS+c
	 BuQ1IUOgEyq4zZumyybNhCON7xUJGQwgGapERnzPYP1wI0z3V3MqZ8M7Offw2KY6IPhAS
	 wMlPc7Wc1g4rSgCSI80SbLDl/T69VTnlYjYfhhRzAohQBIlnJ3lLowXu4qQxlDlJEqFz9
	 9rTrNlS70PD3dZZXyHEFD67byJ2iB5a7IYDlt+yGtMYxQt9ZLYA0MJIdsJox+FFOokIdn
	 vhEHQ4ogP6p93Fs9CNKaQ59I1Qw5acEbR7K2qhh95m1s/7ClqpdhVoCAksvF3uWtuEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SBNKk3V0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.62
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012062.outbound.protection.outlook.com [52.101.48.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4979C606A31D;
	Tue,  8 Dec 2026 19:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4979C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SBNKk3V0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pebWQQUSrLDL/Wnlne7ugk2/eg6W8192R0Rr13khJB7+5PViJDsZEMf6eP71wMiezvwE/JFym6ZE3WiYjCu7grRQ5yZe3UAcCw24+WYkZmvkRVHLg1m/yRkg8sHQJvFDLo0BgCwSkBUGxGrW4cF3GUExCYIWeQFeuGjAa8R1tldiMQxi1K/dXxr8PgIODs53/3LlO/8oIsXLgO4PeZ+ehICH4MfPOBkRPEA8e1xj/24ZA+sRYzHkPy4l8jy0A613iqGEXJT67Qg07kiRftUYjamNTvoIW+ZKDRe/ajMTWsBjFat7IOHdLRC0z4E4/3z3e4gx4AtG2N6jqspvfUOOjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oIX+dKJb30otq58lbctJV4zpkl6a8IIfA98M8Hc73eA=;
 b=XP9Rz+H92HDcla1dhLSsyPrp7SYDt/IW/kBztbsDv51sgAP3X6ay1jzMOKQ65gEGgj7Iqi0YtZ42kBk8b7W4UfJa9VZoqThOsvj0KzkRZbG9k5+5I9TJjdkJ+UGtZLGAq4H21v50iWy2WiDGtEkcxrE/6mvvj0Q7p+tuz6igicGVn30BQKQY6vpXcFd3UNfw7tmyQjZG93dNILfAWq7prGn9x39UDjsikH0+xRiBFM2DhUSbb0ls3iHSFihMs3VZ0yDqmH3PZJrz9/CN5M+cmIG2fcigMiEBSislpG4dA/funWFNFxSyZD9U/6p7EGDuIHV3HxKApuJ/uk58+sdoBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oIX+dKJb30otq58lbctJV4zpkl6a8IIfA98M8Hc73eA=;
 b=SBNKk3V0Gf6q5jJ1pOaz+KFWxV8WY/Ja09pQHJ7wLD1bHIotFLfGuvRHyPec1MFyc6K48aO/zUWc1MJ2Eh3u2XZYetg1df6ML9zZfut2NS3BmLFu4lxdaQpVekCGYWBW+T4NErv+1eGLJMuqgCE7udvlpfIB6QKxJq+Ncnl3U6QL+Jvn4AIfkzTqvUUxOIdwJyXFJ7OdKH2TMDiaeGopeB4pxsjiPDHf+absIqm50xihHdxtoyV/yS3+OtoulvjVVZHubB+D16njFmDmNjCViTRsVr6k0pQPvJUmQhltZHVFIyiwxBi2JNBkchpOkQwecWwsp1zefj4vBoLnKSiKOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by IA1PR12MB6436.namprd12.prod.outlook.com
 (2603:10b6:208:3ac::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 19:36:54 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%5]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 19:36:54 +0000
Message-ID: <3f6f1b81-a696-465d-9a6a-9531aca16a2c@nvidia.com>
Date: Tue, 8 Dec 2026 11:36:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] cache: add SMCCC-backed cache invalidate provider
To: Conor Dooley <conor@kernel.org>
Cc: mark.rutland@arm.com, lpieralisi@kernel.org, sudeep.holla@kernel.org,
 jic23@kernel.org, catalin.marinas@arm.com, will@kernel.org,
 andre.przywara@arm.com, aneesh.kumar@kernel.org, Souvik.Chakravarty@arm.com,
 treding@nvidia.com, jonathanh@nvidia.com, bence.csokas@arm.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-tegra@vger.kernel.org,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261021224557.1827361-1-smadhavan@nvidia.com>
 <20261021224557.1827361-3-smadhavan@nvidia.com>
 <20261029-feline-monastery-07bf67308136@spud>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <20261029-feline-monastery-07bf67308136@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0022.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::27) To LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5)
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB727857:EE_|IA1PR12MB6436:EE_
X-MS-Office365-Filtering-Correlation-Id: b80c699f-fc1c-42c0-efe4-08df55629d4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|4143699003|22082099003|18002099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EHtHUxhWWtWbEPv4tVVGBAyJRCWHGrtTbPwAnf58MourcAEskatjmZa83DdgsxypzVIQ6g3Pb6qQj9HC6Zd3d22qBRu6tGcHLzpLrcDFmHwoR7G+qOowhTb9aFaQIowvsgJAuWeiv+iirEHjewpMuDotfwB4Y2PgIFtHzIS/TXaLQoMkZ3Ntap2Gq01pMcV7i34ZP0M4i6vudf5Rs88ykNmKmsgnWfSMNgOCb5EgIRF+8SATiBjQdxdHrV4teCjeKCyTNrkQs2iANalgVPk20MM2MixCYqcV5/cVx271DoV4sXrnWEXutZPgXudl6f3a9c6n8NKiSjzhNwPSr4+FhnqYxyrHrw7SlPHVdo1QBoFRaJuPTVmQpgwXVpKSlypvjsZ5zpmtfKAlDp5Lcf8vhWYZ7T6s4e8YCPb0E+jiRtM86X/vNYifxi7nL3ZUk3PZDN31pwZDp4Bavpu5hU3MfPPiTyY6Fwzw93mkb3E8jWUJG5+XxAcp4Y+aPU/L/KXxBNVI9k6PLZhCR9q1Z6TU9JtKTb4Lnnvn1Af/DndEmJh+hinHzXo1hYap2brOPJurNM4SgW7o+FQkbPhA5Pi1jZAJqA8EX3jLibp3qOq7hU3Q1kwd3AWcbabGdkfZ7/yM5b601h/zUwN1bkj8NqRe+i/3oZJXdHGrUR7BOLC+Ic8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z0tTU1lKbFBRUkhjdXVzcVVEY0h2R3hURXlMa1pZZUxTblpXaUkvZFVtYkJE?=
 =?utf-8?B?ekpQMEJReGJNL0hKbHM1UjM0clBZeWQ5OSsyWThmdGRlTGFGUnduWmZWRkdt?=
 =?utf-8?B?QjdrV1NveGZwb0x2eml2MVdESVFyd3lQVnFqRC8wNXREY1RQSzh0eDBiSXcw?=
 =?utf-8?B?RTh1NXFjZmxRVnZRSzJBRjJQbEV1Vm1qeENscjVQam8rd21LRUZ0TzVQNGpJ?=
 =?utf-8?B?YzlvM0E5Z2dIN2JVVDVJVkh0dVJ2WnQrbU92Rkt6L21oMXArMlU2U1QwbDg1?=
 =?utf-8?B?L2U2VFp5OWJYajJJQ09MaEFQRTJRZW5nVlpScUVudVdkd3drbVhFUHkyY3dH?=
 =?utf-8?B?OElmSDhjamJTVHhhU3lGUVluWmJVWDcvUzNrYUhnZTB0YXY3QUNTT3B6ckhq?=
 =?utf-8?B?NDNncW9XY3paNmRsenlvUlpjLzR1R1J3VjZ6SEFadGtiUFkveEcwTXZUaGlL?=
 =?utf-8?B?VllLTG55YVRCUExDc012U2puaUNNSC90N05PWDNrem1wS1ZZOGtUY1Z5MHpH?=
 =?utf-8?B?d3hEZ09Rd2Y0dzB5V0VwMEtFby93KzZSNTRIS3lsL2ltSThrcmpmK1hJMDZW?=
 =?utf-8?B?WUFyd01KQWV3amsvODlBRUFOdWZFaGF2bmoycEhJUzhyRFhJRDNvRjVlUkJv?=
 =?utf-8?B?RmRVM3pjN2x2blJjYm43S0JVcUNZYW9aUXZuVFlHSnZvU0dKYTQ3YmY4SGdZ?=
 =?utf-8?B?OVZoR3BXTjh3L1BJQkVUTG9HVndYTFgwaWZyQzI5eDFKRHNXcHZMcVYycnFX?=
 =?utf-8?B?cndDc2JNdUJheFVNVlp2NXZ5R1YzN0RDR1VvV0VmRm1BTENRcmh6c2tSNWll?=
 =?utf-8?B?bkwrQmNPRHM5clhwUlRzT2NjYlRzemRRWVZjU2ZaekJ2am5qUzl1WkVscTVW?=
 =?utf-8?B?VjArTG9uc0YzOHpZek5Dd24yb2FoQzVoNjlIdXZMaHV2TVVqZGtuRnlkS2p2?=
 =?utf-8?B?czBlWWRSeTJWdUFiaFBNaFFVU1A4L2xLai9GQU91V2FMY2ZRKzd1b2ZMMFJt?=
 =?utf-8?B?YVJBdWlNdkNNNUI1OG9JdVAvU3dPMnBIN1dMU2h5cm1qTWw2WUJOa2dkaWtv?=
 =?utf-8?B?cXBqTklBZ25WUi9sejFyMmVsZGFWUTFvSytHaEVMZmg5bUpCY2NTSVFUZ3pk?=
 =?utf-8?B?MTJ0Q0d1RDRDTkM0U2JsRzE4bkNtUXFndlE5YVduNWVDbjcrU2l0QjdHaytL?=
 =?utf-8?B?TUE1SzBVRW90Qzdoa2RGVzBZQUNvdHVsVHZOcFpCSGEvc3ZmRkJ0dm16eS9O?=
 =?utf-8?B?cmphZW02Nmt3YmU3dWlCOTJUVVphcWg4NFIyVllnM1dlbTNsQ2VLdngrUDdQ?=
 =?utf-8?B?RjQwTElqeUVCM05yWUFwRHdETy9Zc0s4bDlLYTdlWUJ1T3lkczFOMU92cHBS?=
 =?utf-8?B?WTRkU0VYVlZDUllvMVBSTU1hUGtDalRQZTAvRGtZVWVCUmRmM1pBdlQ5dFFi?=
 =?utf-8?B?V29hS0VPOTg4MXRKS0NVRXlrVjBMWGVsQndRMHdtSXNXMHVseEN4Nk0yU0Jj?=
 =?utf-8?B?cGxOclZyYndWTTlRSklabTVIVzZURlJmMlFNcHg4YTJYVmdIRTJKVkZLWndG?=
 =?utf-8?B?VFp1TGF4VUR3cGlxY3Juc1JiVHFMUW9VdkZIM2JUVThZUzhxWW9EK2hweHhk?=
 =?utf-8?B?bnU2QkNURFY3Q0txb2E1WFdRb2djRlFpdXpGOFBnQjFyWWVRWFhZS0xqYUFu?=
 =?utf-8?B?T1VZYTBRQVpmZlZQNWt6OUd2R1NYTnAvRDcrRnRPNDdXQW8xcnYwcHMvZVJL?=
 =?utf-8?B?ZU11bmhxaEtVZkRkclNPZFdYd0J0MUJrMkFXSDJNOGxnZmRQVUFPeUhrNUE2?=
 =?utf-8?B?YnpQeFF4UnpGM25uMFovMVR0SVJYdVcycVVlQ3U2VS9EWEF5TjFnckoxMjRu?=
 =?utf-8?B?RjFwbjhHc1R3MWhDRkQ4Skd0L2p4T1FtSkxJdlZVM3NUV1FMUGZGRTJPQWhG?=
 =?utf-8?B?em5lSlhrMm5yL1ZOWklXeGpEbVl2UEJLSkRUMzlsanhreTN3aEM2VkczYWYw?=
 =?utf-8?B?bWtOMWVkRHVuaXhWRUh4ZG5kYmZJNDNUTnBhTlJBb2YrV1dzRzNPNWxubWJZ?=
 =?utf-8?B?VUdGcTAvRG0rRndsa1ZKdjRMdGNpUFFEcnBCanI3enRlaCtzNysyWHJwVkhB?=
 =?utf-8?B?dXJWZ2ZZOFhKR2R3NjBNTHhtRWdCaU5BN0cxUytDc3Z4RHNuWFRieVlHK3gw?=
 =?utf-8?B?Sm1FelB0dS8wVEZUQXZSWURJa2dqWS85MWhZc0dBRVhSaTFzWmR5ejdleEo1?=
 =?utf-8?B?QzhnQXNVYlcrKzQ0NFVNdG55dHR4Wi96eHJPQk4yMlpRU0lobHZ6RUVzV1lF?=
 =?utf-8?B?SFpSQThvMHl1MmQveDJWemNtUktUMi9STkxxdjMzUVRvckZTWWZ0UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b80c699f-fc1c-42c0-efe4-08df55629d4d
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:36:54.6739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wker+0J6Tdybx1xzEIapseYAbD+ZHHHH7VVZ8xohU3YTZ7VEVZqn7en4dlmyJKa+7H91aM+eRRW41Q72m9m6Fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6436

On 10/29/26 4:21 PM, Conor Dooley wrote:
> I acked this on v3, but I don't see it here or a reason for why it
> isn't. Ultimately, you're only harming yourself but still.
> 
> 
> Unless the arm64 guys pipe up and expect me to take this,
> Acked-by: Conor Dooley<conor.dooley@microchip.com>
> because it's so tied to arm architectural stuff.
> 
> Cheers,
> Conor.

Hi Conor,

I'm sorry about that, and apologies for the slow reply. I dropped the tags on 
patch 2 in v4 because moving it onto the SMCCC bus changed how the provider is 
discovered and probed. The v4 cover letter noted that, but it didn't name your 
ack and v5 didn't carry the note forward. Thanks for acking 
  
  
                      it again, I'll carry it from now on.

Will, Catalin: Conor would prefer this to go through arm64, since it is tied to 
the Arm SMCCC interface, and the SMCCC bus it uses came in through the arm64 
tree. Would you be able to take both patches?
Let me know which route is better and I'll follow.

The series still applies cleanly on v7.4-rc7, and I can resend with the tags on 
a specific base tree (or on latest next branch) that would make it easier for you.

Andre: v5 drops the latency handling and uses the explicit attributes function 
ID, as you suggested on v4. If patch 2 looks good to you now, a tag would be 
appreciated.

Thank you.

-- 
Regards,
Srirangan
