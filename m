Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515301;
	b=elrHhcSUByLS4D7DTIaHT+ZBhQd77sM8fGHWra7LrkxLkHE5q6x0UeAKTBqI/tGO5zha
	 M6iBWpbQYUayn5QD6NQdljJIZIoqTdYSGfdMZK76U95iUr5CY0oa6ee+gRI5ZAGvf/xba
	 0NG8Kol474MQE+4fxlD/X38D4xFiwfVayxbHOoke8wtfhc0GgBNlWHtnifpDMKLwGPhXc
	 7f/a14m2UIIK/Djt6wRNXUNAbNqk2HvS+oJAalgE1LIG24OslN9RIUUxpmWW3VfW3bQdd
	 /0mKxdyQinMQpErs5sTEp+leDa46bWRtS482EugWSDpXdywxS+D1mA2/oOddsCcT4HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515301;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=FvEkPwVePI3W6KMTdSnsIDOrLe6qqjkbXgiESP5eFUE=;
	b=aKC06mImUVAX9v0uknarkdvkRnQQ9Kw01Hp5wPo+HnQnTlD2NIduliU7nx+YxrthMrt0
	 8p1qNg2zva0DdwKe/xX4+VjJRzTN26PSc3Gu4fjpVyyFEE9e6ErqUoDItvZTttomcsc+C
	 BVAK8PJHY0MFXSnahpgJ3Koy2dZSUa2z/7fuEc6tbEpDK1u4pMWgZUIyPlrWZs3SnT03n
	 wQGB3KuNCdMM1AdsWJF7M/s/Cv2WNySepJB33sKZ+umSByopLPNoeOVXP6CqEe+7dbAKT
	 bddNqPzF2eHJpzZMvUmeZw4r6HO2XueqA8aLcoeqybx5V/5pC7XC8lKvO0J/v/2Hk2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oJOgwnlo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.33
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010033.outbound.protection.outlook.com [52.101.56.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C70606A323;
	Thu, 17 Dec 2026 13:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C70606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oJOgwnlo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wj2Vpo5k3QVwgVZzCycmcyKb13LSdgE36YN2a/25WT6Y6SvuuQ8tBzdJx4LPaD0u4SH7x+WfONwCU1holZfkwKHVEbwny5KZv59eNWDL8ioZNuWTO0GfOhU0cCzVvq0UgQDC4sFqKa7PdPHe7YWkvWru4XnfQJ76PT2QNyeHXSA1+caLcsqSpkB1kz6rc2oAAxONLX3pERKfGvhxQYSe5XhLMI1CpgitiR5XB1KI/XxlMo7qzuw444aCEtIeUaSYTA1f1ibjcOUlp28UN94obCZHgeWCM3Ngxwsz78sWVt0tVAHuJo6cFjaG0DRO4e2rhw2Ym2KhuATKRU+Xm1m6gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FvEkPwVePI3W6KMTdSnsIDOrLe6qqjkbXgiESP5eFUE=;
 b=x/edK52TGd7d+GdXT7DSRur4mlPVXyrmJtToWVbtFMQCxgyiWDp+V2XUASWkGQikCK76W+BUEpr0E+dKYnHHqET7xAeJDDpiZ1N2vsVeBZ+iwJ4GWJ88EyZ45nRIeUZNgJHCXvI85u7XUDlclATvo+LgCTpLOkIEkAqEAlgAHhXQ9ZeA4PaxFi1DBcVDnOYWc5QrLeBkHnCd9Y8jVXTzROPTjIKmbWEmfhgFcpb3ZEfm+Z6rtQCTPC5gIGAvFEuVekdz/gmwp2bvJWoapBdQbxk7Qt5Sx9BCnVPkXPPA8en/BWpJJu2HkIxuPL/PsgzIOWlwbyMrQ4bAxRh0oC9FhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FvEkPwVePI3W6KMTdSnsIDOrLe6qqjkbXgiESP5eFUE=;
 b=oJOgwnlosaP4rlFQky37znI4tj5SYEBmO5aByyoo5Ky7qru75/F5cLV7+2JyJZsJsKxYEsgsNYJj24jkkpsPefly7fRo7G6HzT27nxfbOk5vzebHYxBLj/E86WWA80RS6D/cr0K+F0z937LiC1i8xWDMWQKyfPTj/P8jqfsKtASlBIHxM68UsaLlhqX4rczuOlrDbmUpDy0u3KXHjVl7ehis9xdrmrdZrvqEZ1uI3uZwSO1OjDymjvgeOJ1dQKu23jN7IjBl2YsCqWndFyVNWbwd3tuYlnjhZwgJ4/VOMJiSWgs6qlS9SlqFzH8skV2n5k1Fw8v/VGgIVclQp6yRQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH8PR12MB7110.namprd12.prod.outlook.com (2603:10b6:510:22e::11)
 by PH8PR12MB6820.namprd12.prod.outlook.com (2603:10b6:510:1cb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 13:48:16 +0000
Received: from PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740]) by PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 13:48:16 +0000
Message-ID: <93a8f5d7-6ddb-4629-996e-4d42f4349e73@nvidia.com>
Date: Thu, 17 Dec 2026 13:48:11 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] usb: gadget: tegra-xudc: Quiesce IRQ before
 powergating
To: Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Felipe Balbi <felipe.balbi@linux.intel.com>,
 Nagarjuna Kristam <nkristam@nvidia.com>
Cc: Thierry Reding <treding@nvidia.com>, linux-usb@vger.kernel.org,
 linux-tegra@vger.kernel.org
References: <20261217-tegra-usb-v1-0-a6a357e33dd9@nvidia.com>
 <20261217-tegra-usb-v1-2-a6a357e33dd9@nvidia.com>
From: Jon Hunter <jonathanh@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261217-tegra-usb-v1-2-a6a357e33dd9@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BE1P281CA0103.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:79::20) To PH8PR12MB7110.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7110:EE_|PH8PR12MB6820:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b2681d6-991a-4d87-3bf8-08df5c4466ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|56012099006|11063799006|4143699003|18002099003|22082099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2WiOUTe+WZXuJ+IlKA1g5PI3qzL+kmiPdwendC270vmrNh8ZODyDf5ZClpti+v//5J9BJsu2E9xwMO40CSp4oVJPdZbnP0t6hXgFOCqfQhHCYWQ7dtlwqKlcDNad2qfKEU3MDV9OJmTzHqbAlTesbZeFPfojluTv2j+U0ncw5N+BV/3Kq5jPtXW9Ak+c0qs2xVsorNtwKub0wLzGwSGlYd22s9zXyXPZIFIUQjbSeE3+LphDGaDaiwlWRExDGal3jSEvhGtD+w1ZjXD5cLGoFJlA50cg/3B0wM9W/Q+IWBa25EMALAKHWTOfEr9slq/RiLWf//8U/c1BCECKEeTmL7wVEl5pB9bDvB8OaE/iky9IY4yD9M0bGtEabj7NXHFmxhENCy7u+hJttyaA5ES9AQ2/EWjDJKddFXR83F6WXdqyyeIIdA7OMAWld24L8zVXnG1LXXhLLRtyJ2wiI9aDnlfOyCidQS8WTSYaXD2mRyWqioy8RIzIBJeHtNGFA3QMY6sjgSdlvWSl+rt4wByyKkZCcnYg3flC1pHx9y896BLVq+ySFAvEVQ0t+49TkNz3b/+Gar7Iww4pTHLwp/DE0N6qjxTHRx7OdDFZXkKDs5E+4AW653tfP3x4qZiQ02fLvfJv3KitVA5dG75MwrZCD2pr1/GNI0kHtzVgsiBDgJ8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7110.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bDJnR1EzRDY2WU9rVWEweGs5NGNNT3U2bE9QaHZMZUE4RVBtVUZheVpLY2cy?=
 =?utf-8?B?ekNQODFhZ3Bhckl2dDhLNlJhaDNDeXZNS2VqbURZUXRBUEh6ckR4S0lqa0E4?=
 =?utf-8?B?empCdWJkb3AxUEFIaU9sY09EQ3ZUWVZpSWFWVGVLNXhaZUZPT1RGREtGbFB3?=
 =?utf-8?B?L25lWGE5RStjZ3B1dkJRc2dJNjFRVmx3d0UrVzBRRUxCbU5vOG0wVmdReXFM?=
 =?utf-8?B?b3RIRlZnQytTeHM5aS9NckNnSGFqTWhjaFlmUW9JYnoxVXRYSG12ZWhiMDNF?=
 =?utf-8?B?aXZvQktXcDBwWWtjaUxSVE5udEMzazZnaHh4RnBxbk1SbEozaGxTSnM4bS9J?=
 =?utf-8?B?VWxJcXJ4MEJ4bXMvdDVkYUZRTmg4UzlleGhXUUM4SFkvWVIvTmVYbFViaVhW?=
 =?utf-8?B?ZFRKaXk5S1dRWEd1dUZhTzBxc3BSU3h2QVFDQmJuaXQ0MTNSRVdlUG9KRUly?=
 =?utf-8?B?dFo1Rm12RVd2c1RQQUx6cHNFdmpoZzc1eWlRaUtqK0Y1SWJ4c0Q1UXlzeTM1?=
 =?utf-8?B?YWJwSXptRTVFMEkzRVJScHFBNEI5YzdjV2lXb3FQcW5SUkNRT2k0dDZXdmQ0?=
 =?utf-8?B?bFlkMjd5ZG5qSUo3cVl2MlkxVDBXbE5tTHlNQjFyWm9kUVlPOTVQWWlWTVdr?=
 =?utf-8?B?T2xIUS93MThSZ2V5dDdzTnA1Z2s1K3EyNHI2YjBEUkprTkZLU0xrdDNZSjFq?=
 =?utf-8?B?SEFteldrckNtanUzS2dWZDRLR1F0WVZjUTRjMWdQRVJObHJxeFFNd2ZPVnBr?=
 =?utf-8?B?UElLaGxYN0NiMlBRRGhSN0dFRStYcVVmRGRhcXJlOUM3dnM2UDJONXhPeTBn?=
 =?utf-8?B?MkVnUzhxNisyTnNhczQxa2RPT3V1RGZramxyY3ptRkIvRjlRREw2V1BBZThi?=
 =?utf-8?B?SWlsbDREMnNzZXhDcTZrWnhOd25FS0pjR2h5b1AwbDkwOEtsZnZKWVdnTlVy?=
 =?utf-8?B?V1FIb3VPZzFxdEVUS1VCR1lrYzFPUjNZV0ZGREJqL2NXaG5jNGlsOGJaay9Z?=
 =?utf-8?B?c1B3L3pJMDBLRnF3OXp2aG03TU9oeXh2OSt1bCtPUFVNZTExQTl4TUxJcjNz?=
 =?utf-8?B?Q0k5ZFRjUHozNWV6aXVNMjh1Z1JvajQrSXU1ZWROaUl2T01kbU5PRTMzRGtu?=
 =?utf-8?B?Ukk2c1FjWk5LMk9ZUGdVMENaTSsweFhYYjJYUTRoQU1hcUJWRm1zRCthWEFt?=
 =?utf-8?B?NTk3clpwcW5BZVQvOUFCWDNDRGJKaXVMUGx4SVRrVm9FdGN4SkUrV2xQZCtX?=
 =?utf-8?B?WTdGNWJBODQ2MzBJMnhtREdyREF1QStQMWFyaitPZkwxR0tmOFpkMUNmMlFM?=
 =?utf-8?B?dTk1M3lEcjZmMEI4M1J5cS9WdHRyVi9RTEo0RHF2a2wzNmdXczhWWk9qMitx?=
 =?utf-8?B?UDh4dUpmRTUwRnhsdmxIbFNDaUpnSmRpSzJkYndST3NoOG01SmR0K3VJOGp6?=
 =?utf-8?B?YWxnZm1Gdlpmd2NnU3AxVE5ZazBDNlFzUStVQnBIek91cWJsSllxdllJTkJX?=
 =?utf-8?B?OCtiMmtwRkRNaHpZTHo2a2VEYm5uYTlSV2pOMnB5WTNuVkFqTUJjRStWZ0Vm?=
 =?utf-8?B?eHNxejZUNGF6VzMrRlBRSGJMbm42cnlMZHY2UXNBWjFkUlN4dStUdmo4Qkda?=
 =?utf-8?B?UEIreE5GYjBvR015NC9xaEZTUGJsZ2J0b3puK1lsOTduTXNueVd6RXUwalZZ?=
 =?utf-8?B?a2hqRFBBa3JJZjI5NERPSnBOZGJELzJkbThNZ0Nmby9EL3QrdXJ4cUNwaE9r?=
 =?utf-8?B?bkJ2dGxlMkRhWHJOLzdwZkhQOWpxNDlQOURVeC9qUmZiajJoZFdkdEs4U2V2?=
 =?utf-8?B?RXgvemVLLzhkSEdRL3ZyeVlnQWROcmVHYkdDay9HSmNwSzM1VE9tZ2RQYldG?=
 =?utf-8?B?RUVkZjRWRUM5YzZFYVNmMmFhZWZ0clovbk9wbEl2MWwrdWluMWdZS0UwcUE2?=
 =?utf-8?B?THZzb253VWNFWmM1TXI3ZjVyeHRkTWh5NloyVjJoUGFZNCtVeGVPamVpbzZp?=
 =?utf-8?B?V1hRQUI4WFhEeVBWMzloZjZjNm8rWWwvanR5NmRCRk1XRENvMDN2bFU4M2F6?=
 =?utf-8?B?RzN0bVErdGdUSGNGNkJ5VHBxVGc4eDd0K04rZkFmNC8zMWxUb2EzZmMyRFFO?=
 =?utf-8?B?djJWZVNSQkdKTFhrODZldW1rNlI4MmdWem5nVks4UmdhaHlORFlzL3F5V1Zu?=
 =?utf-8?B?dnE2eUxGOEg2SHd5UVVPSTF5akEyalIwREo3ZENJQVI4bXpBY2xJN28yUURZ?=
 =?utf-8?B?OXpIRHZIdEpMQzJ2dVRySFBtc1V2TmhockdWZ09lVDdEdlRmdkk3RTV5a2Zt?=
 =?utf-8?B?NTJQZ3pucXAwcEI1cHk4VnVhaXBkeWJVL0ZVR2ZlY3JGQ0tMcVZTQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b2681d6-991a-4d87-3bf8-08df5c4466ea
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7110.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:48:16.6588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0rG5ac6dfig1pOXuwls4GsNQi8CwBFYur69bCbJZgKefv3O6USHeBy6eSceiiTFxG9IXMt/5sAJfqg6G+YdXlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6820


On 17/12/2026 12:56, Jon Hunter wrote:
> Masking controller interrupts does not drain a handler that has already
> started. The handler can still access the controller after powergating
> disables its clocks. It can also access the event ring while probe
> failure or remove frees it.
> 
> Request the IRQ disabled and enable it only when the controller and
> event ring are ready. Mask and drain the IRQ before turning off the
> clocks. Disable the IRQ before freeing the buffers on probe failure
> and remove, and let devres release the registration.
> 
> Fixes: 49db427232fe ("usb: gadget: Add UDC driver for tegra XUSB device mode controller")
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>
> ---
>  drivers/usb/gadget/udc/tegra-xudc.c | 21 ++++++++++++++-------
>  1 file changed, 14 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
> index 9d16cccedddd..7506129d8763 100644
> --- a/drivers/usb/gadget/udc/tegra-xudc.c
> +++ b/drivers/usb/gadget/udc/tegra-xudc.c
> @@ -3938,11 +3938,6 @@ static int tegra_xudc_probe(struct platform_device *pdev)
>  	if (xudc->irq < 0)
>  		return xudc->irq;
>  
> -	err = devm_request_irq(&pdev->dev, xudc->irq, tegra_xudc_irq, 0,
> -			       dev_name(&pdev->dev), xudc);
> -	if (err < 0)
> -		return err;
> -
>  	xudc->clks = devm_kzalloc_objs(&pdev->dev, *xudc->clks,
>  				       xudc->soc->num_clks);
>  	if (!xudc->clks)
> @@ -4029,6 +4024,11 @@ static int tegra_xudc_probe(struct platform_device *pdev)
>  	INIT_DELAYED_WORK(&xudc->port_reset_war_work,
>  				tegra_xudc_port_reset_war_work);
>  
> +	err = devm_request_irq(&pdev->dev, xudc->irq, tegra_xudc_irq,
> +			       IRQF_NO_AUTOEN, dev_name(&pdev->dev), xudc);
> +	if (err < 0)
> +		goto free_eps;
> +
>  	pm_runtime_enable(&pdev->dev);
>  
>  	xudc->gadget.ops = &tegra_xudc_gadget_ops;
> @@ -4039,7 +4039,7 @@ static int tegra_xudc_probe(struct platform_device *pdev)
>  	err = usb_add_gadget_udc(&pdev->dev, &xudc->gadget);
>  	if (err) {
>  		dev_err(&pdev->dev, "failed to add USB gadget: %d\n", err);
> -		goto free_eps;
> +		goto disable_runtime_pm;
>  	}
>  
>  	for (i = 0; i < xudc->soc->num_phys; i++) {
> @@ -4052,8 +4052,10 @@ static int tegra_xudc_probe(struct platform_device *pdev)
>  
>  	return 0;
>  
> -free_eps:
> +disable_runtime_pm:
>  	pm_runtime_disable(&pdev->dev);
> +	disable_irq(xudc->irq);
> +free_eps:
>  	tegra_xudc_free_eps(xudc);
>  free_event_ring:
>  	tegra_xudc_free_event_ring(xudc);
> @@ -4110,6 +4112,7 @@ static void tegra_xudc_remove(struct platform_device *pdev)
>  	cancel_work_sync(&xudc->usb_role_sw_work);
>  
>  	usb_del_gadget_udc(&xudc->gadget);
> +	disable_irq(xudc->irq);
>  
>  	tegra_xudc_free_eps(xudc);
>  	tegra_xudc_free_event_ring(xudc);
> @@ -4150,6 +4153,8 @@ static int __maybe_unused tegra_xudc_deactivate(struct tegra_xudc *xudc)
>  
>  	spin_unlock_irqrestore(&xudc->lock, flags);
>  
> +	disable_irq(xudc->irq);
> +

Looks like there is one more tweak I need to make here.

Jon

-- 
nvpublic

