Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035348;
	b=VBrDMl15ZfKTkAwc2hzmakZDo2qq2qz+XhUa1q6xJ2KBVGfP0oaILS4D/EfMuDdvP30c
	 WFnacRpSzcifET2P1iGpatZjqvNCRrNHM4t6SJ/fGYePVbFhxsYYs7gN9ht80jHCb8fgb
	 RAifyY3EcpvsKH6wXI6Dl1lWCsTB9+JYmmxG/VeAHNaAP6vVgwHZLFgWKUuV9icJiFVQ1
	 RbtttJXb+y5Ee6nOvDoZvYTXjhJFC58FnyYdFLQVsZpho4EN0v4oW72vIrROP01dGkbFq
	 prZ+hZ1QToY6/DizgzQ4BtKq5aw4yV1q0MiBbyG8s/Jn94DYqIHKX9KIbxPFV8UmA5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035348;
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
	bh=hJPTEP8zIzC26oEk54maXA89kd9gCHT5v0R7XWqRDhQ=;
	b=ToQf31Wze2pbPd6x4ARQFnHXFF+cqtwcC4Zlf85yW1xVjaZccd07MV9VEJ5NFqR0QPXN
	 oRk/y1htXV1HkkxlhwQuZR0WliARcabUZOcrF60lrk3LKcQ7m3LyILG2Y1aBavCkWTgt9
	 rOZZ2Riekd9R20whDpl4zNNXOKQZeCz3ZfFv/v/EDyk9pCQrJ0CgOtBfjGzXY0KieDvNq
	 efneqMOAyEpg5Q4kf2IjtiLuZgM58/ce3fPe5qfcULfQp9N29f7kjkRbRMDfzWR+V+qM1
	 kgUTzBFVGKmv5b02/SIxWjqo6rQZfD99BXxbHYtGkaFIYHCqhxbQXo/1/i1LVrrt0aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oIiurBG9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.50
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011050.outbound.protection.outlook.com [40.93.194.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54104606A31C;
	Mon, 30 Nov 2026 10:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54104606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oIiurBG9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B4hVq27udv/1VBVAWL3es4JiKvn8eUcvz2YcDLKguAw1s5src7r1Q1Q0Fku/GBp+WYFYDL3adr05htj5OdLuAU1B/MfeQlVN1EqIFj761wFUDHPLZ4BMVtcFkx7eafClB0xku53n0hSBCHgP1J9/UyEO0uJoO8Dj/adtz9ucu3T61dscgGtiNqkCCfDkd1EevajERRZenv3DfzFhG3MgejwEn9n9viI2huKAyJ/i/JTASSbS/UOdW92irnDw6XJlirX9q2/qM5JAHmiVhDV5H3JBIDdqBKWLuSC0xXF8+s97hud6hdUdkQ0y9xXbeyBcxbdEsLY5f2Il7xV6AQx2dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hJPTEP8zIzC26oEk54maXA89kd9gCHT5v0R7XWqRDhQ=;
 b=dmlGbYaHv8g38ZkI90D9mu8kQsJou+5cw7aEnG0VZP+2I2vuvUbnTRy06Rhqz1C/dEIJ+paOnwg3JtS1uvSIOfOGrV2iiLt5OBg67a8I7weJEeLNQGlE4pGCe1fir6Ln8OzO4R19N4X0kIDOhnfwd9cnBsnC9hgJMiku7D2QJk1sOFxp1B0h80R8yqcK5mbqbpX2CAOry3lvZJqUpx21Yb9CYQ/3rNHcWvslqK/H7T04uNwdLC0xbMLwgK67k8O4WgVbs7Z90tHz+hMuSSW2eYRRm1ndP4a19tOHvbqhATxFwlRYQLFHp6CA+Nkozr21aJkjElnnt5ubZivHFoNOEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hJPTEP8zIzC26oEk54maXA89kd9gCHT5v0R7XWqRDhQ=;
 b=oIiurBG9vJJ867SXNK3Ph+ODKABFOb9V+21WDmz2ce4GIOYt2Er6kPpSMqxJTKG0RAi3idsazaC/E9SbS/6Wv7HcaPyAUzVzGROG4KiRM2W+ysm/M1uyDnj6z7cPecoNrlKzvaTYnZg0RG9wQESwhs66GH7r71Zj1ZFtbPhKan6iz/0qnP7EBnScBtvvi5j4sZ3kMKuoqyqAVM5FeswT/nfth0LqQCV7KciCJmH87CmNJPuYNF7tkp7r32wxaNKs34qBq/9OoZlbLn/JA+R6Pq7gy1fnwMQ6lpv+Xt7uXWT6xN+QmwT4n2pwo3+pn6VKwXFmGWTP5P9loj+krgeEfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH8PR12MB7110.namprd12.prod.outlook.com (2603:10b6:510:22e::11)
 by DM4PR12MB6374.namprd12.prod.outlook.com (2603:10b6:8:a3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:42:24 +0000
Received: from PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740]) by PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740%6]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 10:42:24 +0000
Message-ID: <70327383-fe96-46c0-8b3c-97e42f8e6610@nvidia.com>
Date: Mon, 30 Nov 2026 10:42:14 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/12] dt-bindings: usb: Add Tegra238 XUSB host
 controller support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Nagarjuna Kristam <nkristam@nvidia.com>, JC Kuo <jckuo@nvidia.com>,
 Mathias Nyman <mathias.nyman@intel.com>,
 Thierry Reding <thierry.reding@gmail.com>, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org,
 Thierry Reding <treding@nvidia.com>, Wayne Chang <waynec@nvidia.com>
References: <20261116-tegra-usb-v2-0-42efc03a9700@nvidia.com>
 <20261116-tegra-usb-v2-2-42efc03a9700@nvidia.com>
 <20261123-sassy-fragrant-markhor-c6fbb3@quoll>
 <9e84ec1f-2c41-4be8-8ed1-f9350d9f2d67@nvidia.com>
 <20261124-silky-bull-of-democracy-cdbeae@quoll>
From: Jon Hunter <jonathanh@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261124-silky-bull-of-democracy-cdbeae@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GV2PEPF0001A328.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::692) To PH8PR12MB7110.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7110:EE_|DM4PR12MB6374:EE_
X-MS-Office365-Filtering-Correlation-Id: 34ad416b-b48e-4f1f-0698-08df4ece9e84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	z7NRDLGnOTLdIX/I13rKqtMpdOJCGyN2N/VJuoCmnROY42NQjkoJRgdWSdtA5oDzXhCLFuhxu57YysXFzDksVKT2NZd5QXaZ9rPVzVwYgRdy8Ri71A0EngRW3xXSSi/mxZqnEQUizIK6FmFE5H+EM2P7zDh81Qc02bqX7xLuwPR4dTm+NqAmGDMHU3MIaNsCobkudCd37tUoPiiMNsJvN7Iyj64aQ5Ml7ZXUc2zDzgyCX98rGPJQvQYWxUEWhYsX1GILHVbUEL2rNJYXbOA/xoWUCkPBjVopEc5d9W3OsPmWdoNDPOUhEa1qmxXidvp4h655895wp4QR8Opsl48JslFOYG4V+u8n9TtWdM8QySvvtc7eNgu92eQPO88avIkPjhfaqeobbvGcV40nTiFrLvN1wx81WYZZDVBDC7vNgkTh8C3mdXY3ZTqp8OBhvMxiRjvx+IERpCAyCvcUtZkf4jfWMZfdTie25yFLUSla5ha6u5uRnS+/d0DAqyUVXL9eLtaOmW+o/m8wD/PqKSiBWZPdgNHxYCqOZotxOWEFvB631zru92UAW6OfAcUyhGVGxTENfE2uxlowiBcOdHaXif77rZMeWvSLn1n0ZVv5IVVYn0mFnTskP6vXXd6a1MZ+OXNeU80ZY1ZVR7WkXXwzHtCZnGMkRUIjMpyNQlhJPAU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7110.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q3praXROZjM4cndaNWZzanZLdVQzeExMck9qbDNDWXdLczA2NmdicTBqcDU2?=
 =?utf-8?B?MGtoR2NyVFVvalI4OFF6ZFpNalJVcHMyV0xQaWpqQTJzMEg4Q2pDcFdZY1h3?=
 =?utf-8?B?Nm1DdytSekFNM1N5Z2FUT3QvTUlhS3h0U2xpQ0s2MitpYlFrTFF0cUoxRVdB?=
 =?utf-8?B?aWJ2bU0zc2tjbEM4b1loTVJYcDlKTUI4Wjl2bWZ5WFhSaTdxWTBQQ2J1d1hh?=
 =?utf-8?B?MUQ1YklYbVo3dlNndXUxQzF2L1lMcXd5dHFGY215UDBmVUhMTWRObGJhQXlq?=
 =?utf-8?B?MmYwT1g3bm5vZ0RMZ1EzbE1GTm5QMVk1OEEyNVhYUFdYWmowOUhJNXdwQ2Nu?=
 =?utf-8?B?anh2bjVrMWJyWC8rOVB6QTNKNFFlUUdVUGkvSXUyNDRZQXY4aXdEQ3pXTjlN?=
 =?utf-8?B?bElPZlhrVmlmSzhNUG9PRUtiRVNyOFYxWVlBNWlhb1Z5VFp3eVdtMENLbWN0?=
 =?utf-8?B?NVlRTExMaTJzNys5ckh5cmY3STFoZkd0Q2NJelhFMy8rQko0VTIrZHdSVi8w?=
 =?utf-8?B?cHpsNU9LZDBXTnAvdnc2cFNMNnZFYlczNEZTUWwzcjQwY3dYNWdEOFNLdGVM?=
 =?utf-8?B?ZUxTUFkrTHBodkdZR2NLSEFlTkVXRiswNGdmb3F5c3hFSlh2QUpUZHVmQVl5?=
 =?utf-8?B?anJLU2pIcHVxZk9tVVNuMUpDY2RUR2kwR1BFOWpucjhtWDc4SXNNdzY0Mk51?=
 =?utf-8?B?Y2YvRlhudmFiS2MwTGpNRjlkTmVpNW5waTVNbXljeVlPeFFXSTkvTzhRNCtk?=
 =?utf-8?B?cTVhbjlNWkRHS2VlOE9HVXhKLyt6RzVOQnZ3ekhxTldnanlKeTIwTkxUR1ds?=
 =?utf-8?B?UVdpdnp1RktsZDRMZzhRM0U4ZlVqTEI4c1QrT3ZycldCNlhmUGRaay96WkhX?=
 =?utf-8?B?a0g2WHNqV0VjMzI1TGN6R2NtU2VXSWQxMmh4a2hmRWZUejYxUFV1WWRQcTJN?=
 =?utf-8?B?OGNENVpxSVV2anFGMmprTVBpZTdGUms1VU1PUmZlQjlRajNqMXVlbk9xNUFq?=
 =?utf-8?B?TGJ3OEVwRU5xdHJKUnJBbVh5N1pGZzFoREIvNStIeXlMYzhLemVzdDFHQjkw?=
 =?utf-8?B?cURWNHNPbG90RGZ0R1JpWjkxMlRZWVpncDZodlNmdVY4Ly9XenprcldNL0pX?=
 =?utf-8?B?NWZsZmhvbHJISWdhUFN3VHlTcVVVNDJDa09SVWhPQkJ5U21SY1NSWXZUUVZw?=
 =?utf-8?B?dVNHRUhTU3p3WDFzdURIaHl4R1lYQklTRGJWVFF3dTFFT1phZEtvZG5XazNS?=
 =?utf-8?B?a2Z0WFowSllRcmo0Qlh2N2VQN2ZFWG1Kb0NkQ0pPcnZzQ0pwOEVFajR0UW41?=
 =?utf-8?B?S3ZIYzVvRjFHOTkybnNsNHBpYmZTZUhvMjBXTjdXRmx6eGYvTGNEQ1BjRHhQ?=
 =?utf-8?B?cTBsTXZvOU5YZENvYWJJc1BLTTk1REZQYUJOdGx2TVIzOVo2d1VNemh6cXpK?=
 =?utf-8?B?a2JwMWhHODdrTXRTNGxrSGs0eW0xUE5Rb2ZGT1AxS3NPRWIydTZxSHRlS21n?=
 =?utf-8?B?WWhES1VsNHlGV2JWOEw1Tm1Hd09GRTNFRkZBY2pibVBnZXYwbWlFTWtLNk1z?=
 =?utf-8?B?R2dxUXUwaXV3RVJGV0UyZmkwQ1lySXRUK1o4RjBNdzFlRTV2THFRdHhmOXcr?=
 =?utf-8?B?L1NzdmZJMlVvSnNjWkY0SkhicUJNWTc2UVBVczk3SytsWXVvdmkzQmtPRGxt?=
 =?utf-8?B?QWJ4OERjSU9qT25yTW1zeWdJUDRDSTQrUlNweTRiaDFyQlJGNFJ1b0ttZHdX?=
 =?utf-8?B?U2RFeHprNlgzTHluZjlNaWxBRmNYbXNpSmJYWktLN0txRi9mNW5pUm5aOVRF?=
 =?utf-8?B?K2k4a3JKU1hCSUhpdVVRTTdqR2h2dEZBSWtzNkthUHR0UFREam1oVnNiNVZF?=
 =?utf-8?B?RHljWk82WmxYS3VXRjVPVDY2cDJ6cjc5aldURHludmFWeTFwNG5lbUs5RGJt?=
 =?utf-8?B?R28yWkMvamRTM2xJQ0FaUHIxaFBoZW5QQUI2WUpJVkZvejd3UjlmdjRMeVpS?=
 =?utf-8?B?OGNpS3JHWlZwVjM0dWFaa3BDczRFTDBLc0JBY3lkaUpkYy94Nld6cHREaEZh?=
 =?utf-8?B?NStQNU9OMmZaU1RQZFRMWXFod280emgvT1p4bzBtclczUEhrU29nci9iOFo5?=
 =?utf-8?B?STJCMlR4RkRlS0hVMXVUaUNRR3kvM2VOdTdiVVRwUnZXMG5ZaG5xT0xYc1Jv?=
 =?utf-8?B?Nm5wU09vdlp2cEV0aytpbGdQVkRKUFU4ZGxQTlR0Mk95RzhUYUNyY3QwZEdr?=
 =?utf-8?B?QVVhZTZrd09UMm1TSVJmMzN1V21rbkNBL256N3A5ZzZBTTBHVkpybHlIUDZO?=
 =?utf-8?B?dkVCdFcvWWU4alFpcVAvMEhWaFRGWnU3dWVRSksyQzdZbW41VHErazJkbTVQ?=
 =?utf-8?Q?22UBTYlG40/cSsEBItTEBRafGarnyhPiH8zgsKYKS2utw?=
X-MS-Exchange-AntiSpam-MessageData-1: sOqCqmPSGoTlOQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34ad416b-b48e-4f1f-0698-08df4ece9e84
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7110.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:42:24.1222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oYeKbdcFOPt4Q1pNBmsNTsY05F7fzw394UTsK8sY8bSCLV+95yR9PxqAeogqP881Up+LqnyJ7fZPtgZmYiTJnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6374


On 24/11/2026 07:41, Krzysztof Kozlowski wrote:
> On Mon, Nov 23, 2026 at 01:36:36PM +0000, Jon Hunter wrote:
>>>> +  reset-names:
>>>> +    items:
>>>> +      - const: xusb_host
>>>> +      - const: xusb_ss
>>>
>>> Drop xusb_ prefix, that's the name of this device.
>>
>>
>> While I don't disagree, this is consistent with the other naming for
>> things such as ...
>>
>>   clock-names:
>>     items:
>>       - const: xusb_host
>>       - const: xusb_falcon_src
>>       - const: xusb_ss
>>       - const: xusb_ss_src
>>       - const: xusb_hs_src
>>       - const: xusb_fs_src
>>       - const: pll_u_480m
>>       - const: clk_m
>>       - const: pll_e
>>
>>   power-domain-names:
>>     items:
>>       - const: xusb_host
>>       - const: xusb_ss
>>
>> We probably should have dropped the 'xusb_' for all of these. Given the
>> above do you still prefer we drop 'xusb_' for the resets?
> 
> I prefer inconsistency, so resets without xusb, because otherwise we
> will never move from discouraged namings.

OK, that's fine. I will update.

Thanks
Jon

-- 
nvpublic

