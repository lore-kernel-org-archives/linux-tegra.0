Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798504316;
	b=mqcBBXkAx7xd4+usIXkQT0y9coqUBz/OXVN1h0w0GZsW90hp1gl+HkhnTSuZ2fQv43d2
	 sMwDETK85dQYS/sesm2lxZA+pm9YGuXaTRI4nysUrG5fws5yzv1qad1VAMJe4AMBT58U3
	 hUgP95ERxPptId6/2lWdjE+H/Q/XsSD9gokzw/j3UVkv2fb5xEqhCGKX5MZgPBFQnie5k
	 ID6idv3Ro+8YDpxRVUPk2N5vg41OTJ/gDwOQQNmsQhQKfTKH/Pp6/QxOWizyoL0nfiW91
	 iemOwls4Xh3CeVcvmDyhkIesjLA7HtJyLf/YqGtgyhe6lKe+G95LsMXWrzqYY3z/tPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504316;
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
	bh=NFqMO79F44mUmF5BvKcC5XVDCO9SggSS6kXmAOn074M=;
	b=xoGBHD3e8dShJM4+oxUE6N4ac55ErPZh3A5SlD1kRMuE4+2W8SZ16hincrCtUxDqHo6y
	 czAsyGEYtYIcj6+oDoe+8p/o9dyrp+bMeiC4YriOFmsm1ST24o7kiGHRfhiXLKhhZmB4x
	 0RfV6PXO0h/HKDorG+uBfzv1GLbyEqbPOEnv3MqYpRNohj2v8a6LWV4SosYCnNHRGj6JD
	 yw85WDRvgHvVzC2DCrKtt9rVibeJ23z4Vbi3EG77Fwhx3IASTw3+ATWfDQ4gbd14SxLOw
	 pHTR3e7IVhjHSCIkXOMcaAqaKnoi6+8qRDQ9aWtAPLiCxa9ZzfwxKSdR8zSYYFHYNww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r6RicRcr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011017.outbound.protection.outlook.com [40.93.194.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81DA606A31F;
	Tue, 29 Dec 2026 00:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r6RicRcr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rwaDwEVyDFBYtK0GHlomXO5FAMj3tloebhwk9WIQJk1z1FFOEiwU8rCl7nJozYMQOa9/SUXjgDW+XhbQ11E528uReRe1AGk7WSzomtMvJVpwWSosDg4Nkwo+vNK2ir9QsqPnzOF95jHkJTC1jLm05evOhbLuXkbVLnGY4ibZa60VBqN89hS4aprAy4g33o50k6dl5OgyoRJ0v7K2NhAL4fKV1s+GgfyNesLhqa6AxHfLnpA1GLCjv7CWQ4kjVU53mfuF20EbzDdwBwS9KdK4nHm7Q9Yc47Buvw+J0dlJKMTpKOHu9aym108QeidofbbaBLzIGEU6F1uanUcFKYexRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NFqMO79F44mUmF5BvKcC5XVDCO9SggSS6kXmAOn074M=;
 b=wlGa9gFEWskKufVwZ4zl5q5VkFa9rrl62NIhg+NKM7E1Emv+fYSoCjoCUd0/k3+0qAAoX8jYl7nsM/CSE/cK4VnHWK2r4oTDxeQTuhFw+Az02Ndzv3dFGGAzN0zJAXCipc6zdfll1tS6X9n2cj87XPSRkBFV51F+S6osY6T0ephXglgL9vuKxv1pn+wMA5oN0YN0MZ7S7pAbKcg6RiBZ7AkKHTgnQIo4L0eYRHa+Mbu/r+2iK3uuw9kYc2bueX8beOayuIjIuE1jQqUjpM2snrX6x7Ppa/7oKKPC/UT8MmF5JBAO0A9lIXQwDySV3V6LVHn4UmXxAMJZj7FwAEGMSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NFqMO79F44mUmF5BvKcC5XVDCO9SggSS6kXmAOn074M=;
 b=r6RicRcrJowQQSlTP6BPikK+Is0D/19AODym5mprgjO35YLrDhhyha8RSfYLewyJ506F/sUOxOMDGH0+lifQT/RHQgLBJbpDrRUXU4v4NqyrQ9aO1SRamKkcUF0FRhUbrFGONQVoGLhBO45h7mveGZF3CmSA/EEQtVNpGY2QJ/D+xkqkyy/Q5Hhq1HDMFHKdXm0tdRnY84/cZmhTnQQSzhPkty3gTxjr6F/D1FhLLZFYAFBbHnGUj0wYOZddLUgTtLEbHnhWGY1p6v6bX4JEMhTUZrWVKtIUpvu6VjvlsOewC+wUBj1yJHsDQ4kDEwdDOc4Qn3HJavq2aGT9IduOjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by PH8PR12MB7183.namprd12.prod.outlook.com
 (2603:10b6:510:228::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 00:31:50 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 00:31:50 +0000
Message-ID: <39a13417-8800-40fe-aa87-0d6bc0cf4b65@nvidia.com>
Date: Mon, 28 Dec 2026 16:31:47 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] cache: add SMCCC-backed cache invalidate provider
To: Will Deacon <will@kernel.org>
Cc: Conor Dooley <conor@kernel.org>, mark.rutland@arm.com,
 lpieralisi@kernel.org, sudeep.holla@kernel.org, jic23@kernel.org,
 catalin.marinas@arm.com, andre.przywara@arm.com, aneesh.kumar@kernel.org,
 Souvik.Chakravarty@arm.com, treding@nvidia.com, jonathanh@nvidia.com,
 bence.csokas@arm.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261021224557.1827361-1-smadhavan@nvidia.com>
 <20261021224557.1827361-3-smadhavan@nvidia.com>
 <20261029-feline-monastery-07bf67308136@spud>
 <3f6f1b81-a696-465d-9a6a-9531aca16a2c@nvidia.com>
 <ayAylhX3Y6nUOp_b@willie-the-truck>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <ayAylhX3Y6nUOp_b@willie-the-truck>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR10CA0005.namprd10.prod.outlook.com
 (2603:10b6:a03:255::10) To LY0PR12MB727857.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB727857:EE_|PH8PR12MB7183:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eafc9bd-d447-443d-00f2-08df6543210d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|261223233116899003|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FPejtlimxcWiJR2yZd8R3GFV515vfug7uXSwk/B2Vcv/XNmUV6eeEUBHDWTbNU4ZdeeXNBCRY+EeR/eMCbLXcbvk5O/q71i7ZQnKyktbgrD5L2BieGNHe3DoL1vRC3tesuYwM3tWKKI0COnOKiX2zGQ73HwJf38UpibD1vi2MfhhBoAYx05Weh2adGnvfi/MkaXaAPYj5/iikpEG1FByGayrsedNuoT35ot8kwCDs22Qxd2gd2IGgXg3CHeor5FVuS1dSesnj1XMz7wb2+EtBpig+877NvKbt6HMWmLoNBvo+kPo55N9GPfn/LsFAEIr3hKNRmN0UbzrJpLrO8C16c6Os5Zy0CrzsRjAtaFvPiKSbQP0Pq7E06UUrEs05LzsQqJsy0c8Jb3K+38TF5fsvVDYDLX38Uwe/vAWzL4m2Ska/kNXc+CjY3rqnm5tOJVT+aHoi2C1LDJm/TKUBpxRGMLnOm8feTYRffH7WmGHnxdHEBddM2dff+mSoTzP1DudcsTTNLS/ViXbWxPFaOSjRLudbA/suoLGAsY6wAhwayykLkNv1yuaYRXLIDvvHSMbojJIc6vr3J8kiOmaV7Hcoks7e57NiXdAIljXyXafOSCak4cZDqjkHpNrEvERmnC4uF8gazSiB04miMqDzoyzLqdSrxt0LDq6kDC3YFdVojo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(261223233116899003)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnNJQ05EYlZyYzRSNHRVNStINllNeVlWdG54Q0Z6RVRXZFQ4ampWTlRKdktq?=
 =?utf-8?B?bTlnOTVWRWdiY0hrbnVJcWVqdm9iTktGOGh4bzROZ09FejZvVUlKWTRCMkhS?=
 =?utf-8?B?RXl3SFJuanhYTksvSDNsM3VmM3dUdCt5V3VvcDZnRDRXejUzR2x3by9MVUNh?=
 =?utf-8?B?WVF2ZVUvc282dkZaWE1XVWxwL1ovRkQ0RTRuVWdzVmZ2UjVDaGZvQTJzNkpP?=
 =?utf-8?B?VUE2dU5iL1VMZFFtUVRqTFQxZkVsVklLdTF3SEUyUVRKMEgySGIwSjg2REs2?=
 =?utf-8?B?Mi9iTWhKVHdYYUN3ZmREVVI2ZHNBWHRlNXFDTXlZWDVPMVRwYWJsZWxKUmYv?=
 =?utf-8?B?aVcxZjdxeWNLK1o5V3l5UGF6RnU5ZStyYmhRbnZxVWZoUDNBL2xMM2d0OU16?=
 =?utf-8?B?dzJGa1lmUDkyZ3crNEFKRUR1UVg1TXdCRk5LTmUxMG5Ha0NpcTRWZ3Y0akpR?=
 =?utf-8?B?d0QxV2lndzExNjJ4WEhpZXR4eHo0YVEvNUhtNjE5TEE5NTVqTE5Tb3dLQ1Yr?=
 =?utf-8?B?OEVrRXJtSWJrWlNoOCtqejhHeGlvZzdUZW5rWmYrcmNYaC9lRDk3N2dzUm1I?=
 =?utf-8?B?RS9BemhhVXJEU1ZUOXpCL3hEakdmZDZORkRVZDBuaUdzVEl2WmlVYWY4aXM2?=
 =?utf-8?B?bjNLVzZVK09nTkVGTUlOaDRvNVlhLyt2ZGJFeEk1a2ZldVp3T3RSVWJZcHNp?=
 =?utf-8?B?Y2FBZ1dIUTBnWGVpdVQ5RGpWL29sMjN3Y0U4aVRya3ZwR2Ntb1lsRjdldVV6?=
 =?utf-8?B?VTRaNjlSSlNmNU9Ud3E1NjF2UkMwamNTQnpjRzNlUnRsUlhGUGVVU0tyR0Rt?=
 =?utf-8?B?L0toVEJVQjVIdmFYY000aXhXV0d6SjhpWGdVeEhQMHFYdDlCQThIQzMrMUJi?=
 =?utf-8?B?bjFuTWM5K3MyQnFhOE9yV0NrN3l6dWkxeGo2MHV3YnVqam1Pb3BjMFNtK1pT?=
 =?utf-8?B?NG5ieVdwbEU3WVg5SU9oZUNlSmdyY0ZmVGVzZ1p2SGZ1RE01dEdCWWFmdER6?=
 =?utf-8?B?MGI2TFd1K0ZST1ZVQnorNiswTFgwUFlzQytlbHlBdTBYRjkzTjdyRUNzcDNH?=
 =?utf-8?B?bDlzSlpGZEtMREVCWG5XNS82ekF0M3ExTVVMRUtJMHRRNER3QjE3ZzJiczVr?=
 =?utf-8?B?TDBlM01FQnNMOTJ6WFN6YjRNOXNtT3BLZytDYWhmOTdnc01Da3l0VXZLQ2hH?=
 =?utf-8?B?YWY2SzRZZTV6NU9rQlZoSG9yWnNmc2dzMFNkSDlhYXVJNWg5SEFtcU5yZGRI?=
 =?utf-8?B?cVU3a2FOcytrQWJtTTZoQ1NaQm4yZHNXeW9oNDE2d1hVQlIrOERONk16MHRC?=
 =?utf-8?B?bGRqaUdUSUdQYzhnRWpGdHVlTHR4UGNPQXVrYzdRdzZNUHNZeXdCK0lxbDBY?=
 =?utf-8?B?RC9QMUJFai96ZVBnRG43cnFja01GVjUwRkJ5YVJzYVJrdCtOWG1WRG5HL29V?=
 =?utf-8?B?RlptN1ljQlFWSG9Kd3VWUXBZR0h3OUdKWnhBVnFPUHZOWDdnRndJejJFSzB5?=
 =?utf-8?B?dk1xMkp4VmF3L09FaVBld3AyQ2dFcnpCeWJBNDhyS21BaDAzblhJRTkraml2?=
 =?utf-8?B?QlFsWGJQRVl2SXYyNTZIUjl5dDVCVXN0V050enRTb29mT1VpallkUWg1UnZw?=
 =?utf-8?B?d0NrT2Rxa0wrSEJBdnRDYzNIL0VqNjRMak5oYVc5aXpMMFl3QmZhS1pwdE1x?=
 =?utf-8?B?Z0k0UEtqK2ZibFZCeEdhY2JFTTU5UHJZTzhOUDA2SkVMaGw1MlM2SGIxSVl3?=
 =?utf-8?B?SG80aVFRbmdKZXdyRkVBeHQ2MGZrd3NPYlhnRGFkOEZqUmppdlMzZ1dCc1lK?=
 =?utf-8?B?THZPaUNUV3ZtZjJ3TklQV29oUHlmR3lIbGEyOW1YVU5tR0U3bDVMUUdvVUJr?=
 =?utf-8?B?ZVphZWRWblNtZkg3MkZoVS9XRFVJNWNHYUNYRk5XdVJtd3MxbzQxOTJsTUc2?=
 =?utf-8?B?dHBsQXFZNzVXMXhBZkhhUTJza0lWRE1lc01JWmxRa0JQenBNeU9XSm52djNi?=
 =?utf-8?B?QmNGOE91elZqbUQ0VDViT0UvSnRQL3c2ZGJhaGdhVWVhTktFeWpsSjBWQ3RM?=
 =?utf-8?B?TDJjSHJ0NzdsanBFZnVqMEsrUGlNZEUvdlkrN1J3UG1NU2VRUHFzLzVEcXBO?=
 =?utf-8?B?Y09oeHRscU5ob21QSVVZMDRUOUlxNElwcWdZZzRBeUsycjY5NHZidmdCNXJS?=
 =?utf-8?B?Wkg2N1ZwRTNoS2E1TURYQnY0TG1xZTJ0YmlrUlV5OERrMVdMUGd6UFVuZVFr?=
 =?utf-8?B?ZExQR2wrdjAvd1Npc0pBQkluTnFycS9aRWEyYXdNdnV2bm9VelBoTzRXem5i?=
 =?utf-8?B?ckNxRk1IQzcxTFk4SDg5TjA3ek0wMUt3Z3BlbnZyRzI1blpGd2htdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eafc9bd-d447-443d-00f2-08df6543210d
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 00:31:50.2903
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CgGKDy7nnX4Yvd97aGm856JAoP4lqCCvEypMclPQ9b6VMGYoRQOGyOjHkUiiE11bdrmBpXKwF0BVoE7Jlla/HQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7183

On 12/14/26 10:16 AM, Will Deacon wrote:
> I'm not taking this without an ack from the Arm side. I hate that this
> spec exists, but if Arm want it implemented then they need to review the
> code.
> 
> Will

I understand.

Patch 1 already carries Reviewed-by tags from Andre and Bence. Patch 2 only has 
Jonathan's Reviewed-by and Conor's Acked-by so far, so it still needs an Arm review.

Andre, Bence, Souvik, Sudeep, Mark: could one or more of you review patch 2 
(cache: add SMCCC-backed cache invalidate provider)? Andre, v5 drops the latency 
handling and uses the explicit attributes function ID, as you suggested on v4.

I'm happy to resend on whichever base tree works best for arm64.

Thank you.


-- 
Regards,
Srirangan
