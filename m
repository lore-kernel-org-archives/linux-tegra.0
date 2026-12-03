Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291559;
	b=bAQWv2eDX0maQdeIJ8jYV/+CDQ8z6Y21co0IkY8t7PaX3hEWvlQ8SR7nK41FbIdM7sFM
	 yBP/QgLRFR1PwsMGwgsYOkmZTKb68R4Kn8jizyuByZRp87jO+Xd9XI0SGaExSaow1sB7u
	 XsTp7a0f5e0rGsWNoem9iDlgi/4YFQUXdKX4utnwXpEKpgO6zJjpVcbhs7kGQlAy0FSia
	 fPfOi+BC8qKLFU3UFGkBF7rYUyc8GBUzOtUGkIdiBzHa36nVCbCCXCvX21YgQrrVpQMq0
	 C2maJLDqT82Ejfg46oAxawtHX0HsBt7k5rjh03/QKTFPvKVkDGGK+vkbfsl4jmC6QfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291559;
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
	bh=kZT9RBUtgNcw5MbBACnD2Cl4lr8tfh6GYgkMcsC7DmI=;
	b=YM53US3GarrWW4SMQSAzLo4LOZ89DfHZLICeE9Vp6DlcLPwBtvAIQo52BTTdfNlfhESB
	 dSt/IqtAxjI+M80ggV809vvTbG7zKFH5MVzHgdG/xyVK5a16R4hhiMs8p4+CtEJ7/eVS/
	 6cpBnczycXUC9roZsGhWdkBDo5VtyCzjFw3nh8paatyoLMDqwvGSSN8PSW7oWbI/cPfRg
	 0+9eQl+hduG/SbHYYl/ptn3zEhdVvApAF1zUajfowLoSWRMlUprV3kWotRaU+wNZSkeP1
	 0eov/MDgIJ895ZhY2OV1/sc3gdp6x+gxHh26TQBI7ZbhijQgVjuUyZcxJkWouPoHqOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PkXavs0U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.53
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010053.outbound.protection.outlook.com [52.101.46.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDE2606A32C;
	Thu,  3 Dec 2026 09:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDE2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PkXavs0U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vShez8OJo7jE4+78WL/WLBhSGNnBthgFpAei+USxzzA6clzMUDaoamzynIvGQ6QmsDmJVXsL8TNV7uCrZX4OpxzUbsA/1eZ5mQUG42B5pUGauyQfpEiROTWhbfYb9rG4sIIxlLRebDFDCeVQBEFAWSmHD8mtdHUw7zzI5AywFPlcSDGtf1YbsmNJDfkOgXypORDxe69AG+fwuYNqxOCvT8EQ1iH7llqbdYhMy1A3TLYoJl5bspWQm90tR7YgHvrEDV/xoBrW/qGzh0NerMYFsOFG3n8bLgZFxwvpOX5EiSO1sRvHQdQ/XFhBedTKaTws723+dX0sihFw6OdHDlWHUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kZT9RBUtgNcw5MbBACnD2Cl4lr8tfh6GYgkMcsC7DmI=;
 b=Vhu/pP92nAosUoxJofpSA5reM8dmFiBxEUhZ0qrTf89sPRUVW0/MLG3ft5/sgxJPQeQHOvCr6cL7xWR8VVVx6gFwuFTP+KXCeVtaoqYYbbILz575uX71Jjk+Zua0OgOb3MtotLvvBWs+TQyfZzY6g0o2Nwt5SoipxAo8O132en5HeZHOvoAmm/uIP/Iv0ar/2IUOJwPSub1BDn1Btb6vDu1zAXiLg7pzsodB2BDnkuhAjAzkAvj2MzNnP8sAnAInp2ti/2KVAexEmCNkVeabwXwtO/Z+u2qkqAYYCo09f9/B3yiU+za08qjRKFR2agKtflQXNpZ+LSWCRPFVzYp4xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kZT9RBUtgNcw5MbBACnD2Cl4lr8tfh6GYgkMcsC7DmI=;
 b=PkXavs0Uqfydtgp51yqbVHCRzerB2McSg4YWZSDS4qW8aoP+pn78OTqwz/EZ8lo19oAtP303myuVohopxyokS1p4dEQyQESZiv71s57C/M6LpNL/QUqIOXwE59WQexevE7pA+vFExPyKE/J8gLGxdZTLphPQ1w1ueL3W8KtsuesGq+LXd2nI0k+QbvvRpfTWsPZwkVWpYSqkDbzaKsrwZ+TJqsh6Xvf6vcMTDR4XI1f8LB9ONf/788ClbUrnpNS4U0jy9iY5LlkXtCP8fQfE7ALFKfH4filzy6zfw/kpM6nEn4JYERQ//afVYFUNWnIE9YtXSMtib22GSqhjTcZAmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH8PR12MB7110.namprd12.prod.outlook.com (2603:10b6:510:22e::11)
 by LV8PR12MB9406.namprd12.prod.outlook.com (2603:10b6:408:20b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 09:52:33 +0000
Received: from PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740]) by PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740%6]) with mapi id 15.21.0662.004; Thu, 3 Dec 2026
 09:52:33 +0000
Message-ID: <303587c6-f2c1-4e38-882a-1299de64f92c@nvidia.com>
Date: Thu, 3 Dec 2026 09:52:27 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] Add Tegra268 pinmux support
To: Prateek Agarwal <praagarwal@nvidia.com>, Linus Walleij
 <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>
Cc: Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261119065249.2425224-1-praagarwal@nvidia.com>
From: Jon Hunter <jonathanh@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261119065249.2425224-1-praagarwal@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0406.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::11) To PH8PR12MB7110.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7110:EE_|LV8PR12MB9406:EE_
X-MS-Office365-Filtering-Correlation-Id: 5928f151-bd99-42b2-e7d3-08df51232725
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|366016|376014|1800799024|11063799006|6133799003|22082099003|18002099003|261022105027099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	h1ZnFl57wCpk3GyU/PHSwQknd8gucWgMwecr13agGcrdadWP+RrY7/7zujANXsmtTPaOlo9SVsiUVwrccGXoqLfbkA4qGvQG3wAcRHKRo23LcbvN6eQbq/smkC+EJlGqcUFK1HsDR8sQSEj3QjorZK5dSC97tE8DxZgKtiI2Ywe9rPbN5XkMIiFSXu5CO5KD7ItBDmgji6T0UvyiLATsGhOamChhsnxa4iEL/QbZvhk22a/AXoMwZlE4Zv3b6k7ATKbaudYZU8P2MjZjItqFkRqXdByvQxr1blrTYP4pA3MoKexIf5SKJsYBTLy/IkUCexYSkNK22/J/TyUnGoQoUE4vBg4gWChkbUYBUmc6OBABFg6KVwXK7otuY2oqM8jfxquaKqZqlOChO8M3FvelQG4EogonPHkWjs0F2PZAEJ0HEUAbfoPZyIquDmRkhmjz0WvKTM3OZ1buOAB0ID1eSL36npC0GL+2A0cQP9D5nxSIkxSQaUhGQ7nkan4OsQQBxRULN21JQI8hspXtl41aVOtfHEwjGRHV73KQ2a/aggdKRe4VqZMubCSn6jscRg4MOZ3lKdx1JObW/i3t/Vb0UMOCK30njWzHqAucMxkzzA05h/Vsz+aWdowq4OExuIFazoLQ6b71Kf9el1fbsvSIA1Au7HMu/zw5mO2NsUXhEXM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7110.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(366016)(376014)(1800799024)(11063799006)(6133799003)(22082099003)(18002099003)(261022105027099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZFR2ZHRjY1FoenFEaEJyeERMaTROMnVCK2ZiV05hOE5POFFjVm1MZjJxWXpy?=
 =?utf-8?B?cTFXTWtYOGFMZVBtYzR0eCtGdnlCbTJIRmlOaWUxN0FJcllBWDZHeG1rZFBm?=
 =?utf-8?B?dGFxZ1N3L2Mvd1lRWHhYcVJEVDk3V2lpT2s3MjNwRmpPMHdHcmtlKzNMZnRv?=
 =?utf-8?B?SkJaaTJIREtaTU00NW9DWkpqRU9FV0sxZkdwRmdyeHo3S3l5RWl2Y0tUajhR?=
 =?utf-8?B?ZlI2Z3dtZXJYNjNLbUVWb1hWVGdaZWNSVTRyWWw4c204bEJWSytuN2FYOU1q?=
 =?utf-8?B?ZnZxZTk1LzdMZDkwVEM5YVBDZFBDVi9LVTFpMHJWKzQyWVVUUllOSzNZbXor?=
 =?utf-8?B?d2V2QStsOE1NV1oyS2Z1K2RCMU42eXNIMkJZanRta290Z3hiN0k1b08vTis2?=
 =?utf-8?B?NUU1U1FrZE1CbVFnNG9JMDZDakRRRGF0M1I0bXNYTEhuV3ZYd0xZS2J4R1dT?=
 =?utf-8?B?cHVoT0hHbWhGUm5QdUR3M2FHZm13SmMvWEhEdmdyQ01hamRxNnVmR1NnN2U0?=
 =?utf-8?B?QjV4NDZsU1pvUWFQczl0em9pVkZpTS9QMTdzQkdKb2pXRWVoOE1kdTRIcWQz?=
 =?utf-8?B?emZmMm5peDhKYnBZbzdSVk80K3JGdWhTSnVxL3Z2WDE5bkZEQWdMWGhST0U4?=
 =?utf-8?B?UkhPSlI4VkxzcGR5cGxCdFJmUW5UYnlLSW1YdXk3bnNZcFp0SnB6SDNRYTFO?=
 =?utf-8?B?blo3cU5JRHRrRzg4bDViblMrUHJuQy9MdFYyb1lZRnhZeW1jWVp5NnQzTEVS?=
 =?utf-8?B?UXlHY2d4OEg5cFdHNVZ3blhNYi9rZ0FkV0V2K2pKZmZaRlNoYnhYVEVVVlVF?=
 =?utf-8?B?V1JEMGZlRGVzU3RPVHEwM0VxZ1ZRSlZuRm1WMTllb0I5a0lKOW9uMVVPRUJY?=
 =?utf-8?B?TWFzdytMTWV0WThZN0ZoL3MyOThSQkFDV2U1eVNKKzY0clhhem5vcW1zSVJ2?=
 =?utf-8?B?YzkzWHIxTldvYWVpOUJHZjdnbXN2VmF4ZFJtazNYd1J5dEFmZjhSVWNwZGVK?=
 =?utf-8?B?clNJejNsem1TaVY0NHNIVGRVeU9acWFpRjVuSVNxSTBBaWgxWWE3M095eHda?=
 =?utf-8?B?ZFA2QUdBcEJhdG5mdnprSDBjK0tZM2pScFluMHc4b0FNVFczcHdXaG12UkNO?=
 =?utf-8?B?NjB0UitaUWZBQjhDN2o0dlZtbVNIZjgxaGpHZGxOUm9rVzVlQndTNS9KeHFi?=
 =?utf-8?B?NDluYVgrbzA4SzdNeFdBdDExTWRQRzZ2WUNJWmdsU0h5WUhQNUpwbUJZRFly?=
 =?utf-8?B?UVdKcU5SSDNtcG9DVnpMOU9kTEhRbEZjL2hERlVhYW5NWWp6ZVFvdkJCb05a?=
 =?utf-8?B?bFUwR2JoQjBhNnlwaHg4VGVNVWs0cTZtUTFGNUNzUkVKOXBTTlBJY2FaME9i?=
 =?utf-8?B?U1lCQlo4M1M3M2ZBTCs2Z0hDN1lVcXBpRExSdzUrZ01JTklSZXI1dERRNUE3?=
 =?utf-8?B?Z2JtM1F6c1lKUWZveE9rZG5aOTNXSGdyTGhLbE9nbzFTazRUVEE3Wm9zcmRF?=
 =?utf-8?B?RngxVzh2aW5rWjgyZ0hOVU91NHBESStMY1RVcUUvbWYvbExVUmRlcTJpUm9Z?=
 =?utf-8?B?U1grRXJHdG9Ncmw1WmdwTi9scGpFTEhFbGlvWXd0QnYvYjUvK2UyWFRwY1N1?=
 =?utf-8?B?NmdhMnZkeGpRZnBTK2dDdmhTeDdPYU56Z3hBN3dWdWFuOVFrbXZYalVSQ3B3?=
 =?utf-8?B?UzlnOW1WTG5XRDQzem15M09Fb3VVbFkvazZtOSs4L1k3czlONDZWbldlTlhD?=
 =?utf-8?B?V3lXTGxwTGEyMFdqcjNPU3B1V3Nhc2VzakQ1VDU0SGZUSUJ4SHZNVE9MTVpQ?=
 =?utf-8?B?WUp0dUMxSWl0YW95UDJ3TjBibXlPdEtyWXloUjZoQTdBTkZtUGJ3eVdCR1lS?=
 =?utf-8?B?emtwMk1GSU4xeGphT294OHFSbEZudGx0MmxtYnc5cm5SbmdXaEJYUmk4MXp1?=
 =?utf-8?B?Y1pQVWQ5cGp4QjE3M0dmbDJ1b1dIakJnNERheGlMWWZmNmdrU2NZbFRVbzEr?=
 =?utf-8?B?NFpWUyt0QmNTZ1pKZllKbjcwSS93OElWOXZTNFRpbnNCVExMK05yZVZHMlQ3?=
 =?utf-8?B?SG80ekgxQnpuamJDZGR4eHdGNjVqcURtbklRMmlVVUQ4SFVOZGd1N3oxU2J1?=
 =?utf-8?B?dHFCOC90ZEdPbkhFZ1RBSkNuWVNXTk5nQ0JVYUZXNnJBcjFvK0lFQ2gwbCsr?=
 =?utf-8?B?bWVpRTQ4d2NlNWtHQWtMYmR2Rko0UXlpS1llUE5CZ0FGUmtndkZncUgySFF5?=
 =?utf-8?B?OHFXaHRjN0xPWlBVSkxhOVVyL2xrR3hjblFqMFQ3UXpPZTJLWHJGSCtGeDdj?=
 =?utf-8?B?KzNLZWR3eWVKQ2U5TDNPcXRuaC9qOE9lcnN0a2VUZTNtWGgwWW5ramZVc1NJ?=
 =?utf-8?Q?BjSAmgNL5KIu7hzzA+ydEaTrnUri3O/SSKPkIX6UCRsoW?=
X-MS-Exchange-AntiSpam-MessageData-1: P7DgnpEqsPSugA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5928f151-bd99-42b2-e7d3-08df51232725
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7110.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:52:33.3551
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GA9Fo+SR+Nw8vHqkQJOE1advWynrJ+xkBMO7ygqBjtQaki9gWsmpM5zb8oR3TlPR7ZhkraY0wV+5kZgSfxsc+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9406


On 19/11/2026 06:52, Prateek Agarwal wrote:
> This series adds pinctrl support for the three pin controllers (MAIN, UPHY
> and AON) found on Tegra268. The pin, function and pin group data is
> self-contained in the new driver.
> 
> Patch 1 adds the ARCH_TEGRA_268_SOC Kconfig symbol. This symbol gates the
> Tegra268 specific support code, and PINCTRL_TEGRA268 in patch 3 uses it as
> its default. It is kept as a separate patch because drivers/soc/tegra is
> merged through the Tegra tree rather than the pinctrl tree.
> 
> Patch 2 documents the three compatible strings and describes the pins and
> functions they provide. Patch 3 adds the driver and the PINCTRL_TEGRA268
> Kconfig symbol.
> 
> Patches 2 and 3 build without patch 1. PINCTRL_TEGRA268 only references
> ARCH_TEGRA_268_SOC in a "default m if" expression, and Kconfig treats an
> unknown symbol in that position as false, so the driver simply defaults to
> off if patch 1 is not present. Patches 2 and 3 can therefore be applied to
> the pinctrl tree independently of patch 1, and no temporary build break
> occurs if the trees are merged in either order.
> 
> There is no Tegra268 device tree in the tree yet. The device tree nodes for
> these controllers will be posted together with the Tegra268 device tree
> once that work is ready. If it is preferred that the bindings land
> alongside their first consumer instead, patch 2 can be held back and
> reposted with the device tree.

...

> Prathamesh Shete (3):
>   soc/tegra: Add Tegra268 Kconfig symbol
>   dt-bindings: pinctrl: Document Tegra268 pin controllers
>   pinctrl: tegra: Add support for Tegra268

For the series ...

Reviewed-by: Jon Hunter <jonathanh@nvidia.com>

Thanks!
Jon

-- 
nvpublic

