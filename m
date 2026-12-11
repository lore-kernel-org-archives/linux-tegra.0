Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975043;
	b=CRxT+zWSfbwyxtj3KS0KeijXjtQBATraBy7V+N7Lyrk1fqorDRMzjX4IxnQ4hKI+U3US
	 REHN1ncMcvpUw7aJoseb7J9oIPBW/oTCCVQdJxNLgrPQ40c1MFO8zGptH0eRveu2TwrxW
	 B5pdJy+mizJ5dL2lcJUgNc+5hzlo4Emjd6z859mlbSU48Xxln9q2/1Z5DY5AKBJCEEjdT
	 iI4wKDvFANFOPh2g9XF7M1/2LppQulK3ZnU6WC2vODIrUUUQC07wPieQBesc9+0Itv8WY
	 FzN5gTvhkRPNkAKTqbCq5FUgD1HMywOgz1vyX1o7upcj958B7XVxl55rUS7iTfBCwOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975043;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=asWuWS2pLEOW1ElZk/IGHqpLGgVNqYixQ7uBeVwQ4T0=;
	b=sqLfyBRDUdwhLsKPFKFwdsa4a+PiWJOlgQESo+MwiFYf92L+9LVUkePcqa61dzsM+QHQ
	 WmxIusNZO0I72G+6L/1cftPsIiQBzHZZ9C+2tYQH+pXICykCwNkKLQbmc1ltpe2QZHlM2
	 JBjBWGmif5XkwrUidHKle6i9SEKKbU1EVD51LEzY4REicOWhPDIGRpgsM/0VROl8a1z4H
	 AKTYEtDoxfMncyFEedxu6kSI0NxTAdw5gv+qRCMoFZ4h0Y5ZYVWrbIpELn+5t4Bd+Zxtd
	 VnAEl2s4hRwQ0wi27TQ1lHPdI/TGhW1Zrg9+b3PZaeURU9lfpO/wN3boeLX7sZwtPUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gJ5JCm2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.67
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010067.outbound.protection.outlook.com [40.93.198.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D914606A31D;
	Fri, 11 Dec 2026 07:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D914606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gJ5JCm2Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KFwq/WNV+MTpSWu4e6no4R47II3oNED0+w7QVfBGVKXeJP8uAIAc22TDiO7lhV8Q3BNf7BoLQFNXhyAmAo81xe5LMV1c75xLQ6iI21lZfHKBtaCAEar8johBayCmSjG8NOnlJvc4GU7Q3Av3bWkIYEktnqQ0L+y6bznBFvqnoTB9bIFFRuXU24WdJ3C6bqQacqN/iU3vFixs0f4gg1aR3/cO68wRnWgXDgy0XttVCIorXknqWOnCvdbrR9gy/MjfmDddZrfIJiVqYd2uDaqxOtfO0COflmoPiRHWGUvBiLYKg2bEMxK9Q7K5I4IfwFfPA6Pc7oUcH98y36iPNRQqnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=asWuWS2pLEOW1ElZk/IGHqpLGgVNqYixQ7uBeVwQ4T0=;
 b=mk9ffoJr77OZwtQB0RxWXfFmKY0PaShZSYJZDoFGE0mTUfmBm66dhxzYtBZZwhq7YoSk+NaDm7bNbI8KyDD9/itH5leXRc1qPKLSQ9xxjlBIKdBBlcvUzhZaqUx6bZB5uBlXPKNf5TILgmSl8B43uDZfMVr6UifeKa3ZA9VazM6LPmABJYFPPBqaC7gufxj+VddqKqvBTgRXuTRl1IJHL8oW8z/qzngZ8vZ8wTLQ35Ocivd17wQY02mrtGqE+5tIl7ihN/VllGjKXslADuFiJgMO9v9wXcRFHcu+5zqJWJYogDgXXNGDJ8RyOt0/TnLZM799sMoQSA39z0DWLj+cRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=asWuWS2pLEOW1ElZk/IGHqpLGgVNqYixQ7uBeVwQ4T0=;
 b=gJ5JCm2YV7C6GqtkQyDowo9VGkVB+7J+ricg7xw8oqm6QqNn3yxZrfDt+5GFHbgQkRuW4PRMWe/XrmDWaizuo/XoRhSNWFr+4j4wgG2Mvd2GmRw8Bu0SoLSAfMWaiPwaQdnorp0dp7cEL88fNh6pr569xvpnEoTqsBp9eSUxchqLLaaszUgDgoiT9Bsc2SAmFf6lTBioJRENOJPwaAbbNjv83p6dA2mAPtstFKiuw87872+xC1HrOxkdjt82qF+iSA0oBi8x9nVFIvFlQf0GcKlXMnRnUT+XZPTar0370sXX974wfgLlY3KdssIBpieh1s+ayk/go7qIzhRUQeJ0Ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DS4PR12MB9561.namprd12.prod.outlook.com (2603:10b6:8:282::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 07:43:57 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 07:43:54 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 Svyatoslav Ryhel <clamor95@gmail.com>
Subject:
 Re: [PATCH v10 10/12] drm/tegra: rgb: Parameterize configuration based on bus
 flags
Date: Fri, 11 Dec 2026 16:43:50 +0900
Message-ID: <rD2kI0J3R9WlfDQx4Vv9eg@nvidia.com>
In-Reply-To: <20261208124141.181932-11-clamor95@gmail.com>
References:
 <20261208124141.181932-1-clamor95@gmail.com>
 <20261208124141.181932-11-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY4PR01CA0012.jpnprd01.prod.outlook.com
 (2603:1096:405:26e::14) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DS4PR12MB9561:EE_
X-MS-Office365-Filtering-Correlation-Id: aae7c2f1-6f4c-401b-ba2d-08df575a8187
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|7416014|376014|18002099003|22082099003|921020|261026121527099003|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|11063799006|4143699003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Hh22nQIWbBcR6UUC3hrbh8r1dJiCGpvb51QgLBDbhBnrWyGjRsvSgmvxak/jv86VZFJsFVVk8KwFzSCxc+wp21xfVL2lS/NJ5Lq0qed3ypQ+AlIZW/FX9lpwylyBKNvg0pQOJZeLbdZpNrzkiUhl+CvDE/m4hZhnRvajOJlJqS3/nPKfmfZFurRI1HgpfibOwnLEXPm83w+ycX4lxi7XSJKvyK0cD5CaGKbaRfIPZbd9128I2TW/80JJtyEeEcfveGkcJioWmdZ3JB4s4FR0VPB8PjSD1my/7b8fMnuNXdcfJf68AS6z5H0RA9RTqpEsoSKY7Rd24ou/mIpbCTOOIpqDn9tpgx0DbQkfHSFrE+ma6F2nJBiHnxUc+lgYrmYJjjOp8NAvJJLbUSnTIP3OzE/lA39bTMJxhzqIC9JN44BpcU7MIoetQz2JUmv1gXQ6k67eEqypzzIeSTAqHdwW4M1EfYnJhLjyeROJRkYavndRrOmzeKps0HQAheOmttxu3HRJ6lIHVcfOwDyjnMali8lYVDBR3+mWXtBD2102jXxp4upWOIdoI504tfbckTPfnAnPahFUKgAxG3Y4g86zJi+gI4H5yHGHf0AeZcZ4m+56TQ58Fl33BuBqHPz+KmeMWu8uznV0QLjA3StuIHG6N2x8hgO4TC8pmIE1Dx9Vn0w86IKis4oo0DNxOpEt5m9WlTPbP93PRNAv6n5/emizDQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(7416014)(376014)(18002099003)(22082099003)(921020)(261026121527099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RnlFZUlEemlXV2ExUFIwellHMjJZMms5NjAyUEdjSlJwTU1xTy81NHl2Y3lG?=
 =?utf-8?B?NkpwOHJtdEM2Y1kyWWRvVjJFRVIweTlGNFN1SEI0OFZFN1Bpcy9GNmxvUVJM?=
 =?utf-8?B?eXNrTllRYkhySkJmWXBMenBmcGlHU0VBSElNdExaTC9LR0dLMk9ZQVZGdTcr?=
 =?utf-8?B?b2pGa0FNT0tTbCtlZk5KUUtWZWdGaENXNjBDZ2l6Zk9FdDZaVVZoa1RMNTlN?=
 =?utf-8?B?aklNTUo0WTF3anBOY0VMaTlycFF1eWJYbXgyelBDUmwwU2NyTSsrSDZFRDFw?=
 =?utf-8?B?YTExUVFMSTlORVlJOFhIRERtd2laRElGUWVBeWlsZW9HM3NDTjR1U1UrVzFY?=
 =?utf-8?B?THZuYlB5V2ZGME94WVd3V2lueXU1M1VHY3phUDlpZE00dUFkNFJmMGc0bnV5?=
 =?utf-8?B?TlVZUFdGQldTZmRESDhyVUFMV00zRVcxYkN5anZJSEVxdmpKSzNSQk53bGtP?=
 =?utf-8?B?a0doSmJsdXcrRno4YzVmMUU5ekgzK292ZmtreHRKUkQ2S0tUMk8xd1ZYR2V3?=
 =?utf-8?B?Tmw2cXNmSXNqN2syNnBBa3JsOFBaUXNvWFo2QWxWN2RzbnlXRE5nK1FEb3Nz?=
 =?utf-8?B?QmROd2FmVU9JaG5UbGhYM01EM25IMjBDbmY5RmwxZGNaTzRnQmRJcXlpY2Ey?=
 =?utf-8?B?Ym5lK1FWNzdBTE5kSzVIZDRUd2hMcHNvUnVmeTVLdHQzckhmRG5ndmxQajJ6?=
 =?utf-8?B?amJ4RlN5cUkvbE5pUWx5dFBic0l5SXM2SFdRa2h5QTJSMUh1Q0JvQ1pUc1Bq?=
 =?utf-8?B?QlVlRlJYU0xCdEFkb2h3cys3SkpYVTMxUzZtL1VEQWNudGJJczROR0JiVlpS?=
 =?utf-8?B?Q0srOWcvdVNBTXUxaElIVThQZ1QrVGlxb1ZLcklMc3h1dDBwbFE2U01EK3cw?=
 =?utf-8?B?YkQ0WGxEQkhwZ25mZUZxeWRxYWtoclJMc1ZyQlUvZTBTbzBZUnRHdTZNMnh3?=
 =?utf-8?B?ZjZkUlRLMFJWdFFRSjNKQ0pEQWNFWWZ6MU1QNFA1U1QyczJNbGl2R0FjaFZy?=
 =?utf-8?B?M2VOaUFFbFdGYWw0VkxXcE5HZXV1Uk5oeTdBb0R1S3hGOVhIS2dpbks2aFdP?=
 =?utf-8?B?a1d5b2RhZU1yLzdUbmk5ZU91ZWpaWHZ0R3IrOHdyWTNJeCtKOGNIZHJSRzVh?=
 =?utf-8?B?REdHY2IvdWFab3o3SkZybVB2WE03dzhUaThWYWUzTjFrVE80U21zcDRQbytP?=
 =?utf-8?B?VlZ2N0pZUVVzQjFpZzQ3VFdDSGYxcFZJV2tYYkJnd0N4cm9UamlKenRXVXQr?=
 =?utf-8?B?Und3T2pHa1Fha1ZuUU04M1FIRXNIVFZMWUlYTzlVMWszUDJSOGpDa2NEaVB4?=
 =?utf-8?B?NWtQemZCVXA3ZHl3c3FKWGZob0hXNHE2clRhQzFTS085bDByRlpCZDQwaHlN?=
 =?utf-8?B?TkFCQ01lbkk1ajR5WFdST0N0SVhINXU2dzhWVXJOV3dBaWhzbWExNkZoYXVt?=
 =?utf-8?B?OHRlc2w1cWlKY29IZW43ME5oS25mSkVuQlZXQmtXM0t2RHJRbng3Q29yRmsz?=
 =?utf-8?B?bG1BWDRUQ29pU2VjU0E0L1pGaWt2Wm02MDI1MEY2VDVHSmJkalI2ZU4yTW9h?=
 =?utf-8?B?cUQzbTR3NTNvcGVheml6dkpFZEhaOUNFWm9WdDZKOG5nMjBCZnNOZzY1UTRG?=
 =?utf-8?B?L0VHNEZlV0xRTndQbVM3S1B2MDlBRjJrdjdoS0ExMEkyUDB5V0VDYmJuQyts?=
 =?utf-8?B?MUVnY0tRSnoxQWUrNkd1M0Z1Z1VITXZYUHh2QXJlYlpya3Fpdm53NGkxTG1S?=
 =?utf-8?B?WWtHQklIN1JuMXVPaXFYbjJuU3FBcnVTQTdwQXJmZm9xSjJjMlFicjNzM1JE?=
 =?utf-8?B?c01uSmJqM25DNEFpZVJHMy9vR01qdkorMVhDZ0dCS3pzWUx1czh5aTNkNm81?=
 =?utf-8?B?dWdOTVpZU1U2ZjZ4V25WaHdCUWJ2aWdySjNiSVN0Z1hCME1yZ0JUTlppUHYr?=
 =?utf-8?B?SFduczRUR2g3Q1lKWjNiZ0JQNm40ZkVQM0tQSnMvSmV6UlFDbjRFb0RCRWNz?=
 =?utf-8?B?ei9DMHcycVVvdG5WdWRoUTNMTk5WNmowelFYUTUxZWpNM2g4N2Z6aTAwc1B5?=
 =?utf-8?B?eG15ZGVaNXQ2RUVzQXkxNkwvZEtQU0hWVmg0QlFGc0k3eS9IZzlpTE5idVBY?=
 =?utf-8?B?VlpqRkl2TExkRXM2TjVHK1lRUUNWMkdMRm9EdUEzT1U1NDVKUWJSZ2RFSk1z?=
 =?utf-8?B?TEVxZGxqZVlydnNGSDBBdlJ4ajFNZmtoWUZFeUJ5ZWVrS3NxNFlDWkV0TWhX?=
 =?utf-8?B?WGd0TjM4RE1YOWJmR0xGeEVOdXlPSmVVRVVQL1hjMnRTV0RqZ0lmOGI4MVl1?=
 =?utf-8?B?S3M1U0h1R2JJOGFoQittYTNUNGdsMDRCWVpIQ1N3RmJ2NVAwYmo5bzBFV0hG?=
 =?utf-8?Q?2VkuefurBhj5qZ1BOmiLCrKomcQc84KKn2cN1s+xohorL?=
X-MS-Exchange-AntiSpam-MessageData-1: WAN/mHQPdDR/Gw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aae7c2f1-6f4c-401b-ba2d-08df575a8187
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:43:54.4060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZYRnZYyQan24dbtangaJAPRNFIxOYH7walAi/IG2Aerv7ibDawWGFW4D4NXweM3omGLpFAYgTrvjtZxm81w7qg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9561

On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> Parameterize configuration based on bus flags passed from the bridge or
> panel. The supported flags now include pixel clock polarity and display

Pixel data polarity. The pixel clock is different.

> enable (DE) polarity. In addition, add bus-flag state checks and
> fallbacks if the next bridge does not provide any.
>=20
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/gpu/drm/tegra/rgb.c | 49 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 48 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> index d48d498068ac8..c6babfcf640ff 100644
> --- a/drivers/gpu/drm/tegra/rgb.c
> +++ b/drivers/gpu/drm/tegra/rgb.c
> @@ -5,6 +5,7 @@
>   */
> =20
>  #include <linux/clk.h>
> +#include <linux/media-bus-format.h>
>  #include <linux/of.h>
> =20
>  #include <drm/drm_atomic_helper.h>
> @@ -106,6 +107,7 @@ static void tegra_rgb_encoder_enable(struct drm_encod=
er *encoder,
>  	struct tegra_output *output =3D encoder_to_output(encoder);
>  	struct tegra_rgb *rgb =3D to_rgb(output);
>  	struct drm_connector_state *conn_state;
> +	struct drm_bridge_state *bridge_state;
>  	struct drm_crtc_state *crtc_state;
>  	struct drm_connector *connector;
>  	struct drm_display_mode *mode;
> @@ -117,12 +119,20 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc);
>  	mode =3D &crtc_state->adjusted_mode;
> =20
> +	/* Get but flags from the bridge state. */
> +	bridge_state =3D drm_atomic_get_new_bridge_state(state, output->bridge)=
;
> +	if (bridge_state)
> +		bus_flags =3D bridge_state->input_bus_cfg.flags;
> +	else
> +		bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> +			    DRM_BUS_FLAG_DE_HIGH;
> +
>  	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
> =20
>  	value =3D DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
>  	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
> =20
> -	/* configure H- and V-sync signal polarities */
> +	/* configure H- and V-sync and pixel clock signal polarities */

Same here, if it's referring to the PIXDATA_SAMPLE_* programming.

With that fixed

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>

>  	value =3D tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
> =20
>  	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
> @@ -135,8 +145,23 @@ static void tegra_rgb_encoder_enable(struct drm_enco=
der *encoder,
>  	else
>  		value &=3D ~LVS_OUTPUT_POLARITY_LOW;
> =20
> +	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
> +		value |=3D PIN_VALUE_BIT(PIN_LSC0);
> +	else
> +		value &=3D ~PIN_VALUE_BIT(PIN_LSC0);
> +
>  	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
> =20
> +	/* configure DE signal polarities */
> +	value =3D tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
> +
> +	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
> +		value |=3D PIN_VALUE_BIT(PIN_LSPI);
> +	else
> +		value &=3D ~PIN_VALUE_BIT(PIN_LSPI);
> +
> +	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
> +
>  	/* XXX: parameterize? */
>  	value =3D DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
>  		DISP_ORDER_RED_BLUE;
> @@ -163,10 +188,13 @@ tegra_rgb_encoder_atomic_check(struct drm_encoder *=
encoder,
>  			       struct drm_connector_state *conn_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> +	struct drm_atomic_commit *state =3D conn_state->state;
>  	struct tegra_dc *dc =3D to_tegra_dc(conn_state->crtc);
>  	unsigned long pclk =3D crtc_state->mode.clock * 1000;
>  	struct tegra_rgb *rgb =3D to_rgb(output);
> +	struct drm_bridge_state *bridge_state;
>  	unsigned int div;
> +	u32 bus_flags;
>  	int err;
> =20
>  	/*
> @@ -204,6 +232,25 @@ tegra_rgb_encoder_atomic_check(struct drm_encoder *e=
ncoder,
>  		return err;
>  	}
> =20
> +	bridge_state =3D drm_atomic_get_new_bridge_state(state, output->bridge)=
;
> +
> +	bus_flags =3D bridge_state->input_bus_cfg.flags;
> +	if (!bus_flags)
> +		/* Set safe default bus flags if bridge does not specify any */
> +		bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> +			    DRM_BUS_FLAG_DE_HIGH;
> +
> +	/* Default to DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE if nothing is set */
> +	if (!(bus_flags & (DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> +			   DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE)))
> +		bus_flags |=3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE;
> +
> +	/* Default to DRM_BUS_FLAG_DE_HIGH if nothing is set */
> +	if (!(bus_flags & (DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_DE_LOW)))
> +		bus_flags |=3D DRM_BUS_FLAG_DE_HIGH;
> +
> +	bridge_state->input_bus_cfg.flags =3D bus_flags;
> +
>  	return err;
>  }
> =20
> --=20
> 2.53.0
>=20
>=20




