Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284306;
	b=sIpAZbfH4il3FkZPcy1zwXWeCKG6hh1Uc73fxBss6bjWXoW4P2vhVRqp+18YzL9p1onh
	 /7FjwQ63LcKBJo5YpjPUW6NDUqW2zzeYUERPX/a18RHlRC1zCJDyWYakqyiD+ffE/WmP0
	 xLrqXdGdg7uskoC9L2h8l+HZyuIHMTvrIiMPhuy9MIsgUFJdVM6uHeQBVu70k3u2smyKc
	 /MogPSE+wBrNYY7MXV3nqA6YOpZD+C57wjj/OmcB1W1d8V4HmTedN4bpDPE0QShIxyJ3p
	 HfE3UlaCst3CfHXdPs/Y9RyIa+prjhGIUpyozATu+Ykb66af4WY7+A0ZRhN5fckZc5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=;
	b=0b1vmdyKGZBKcq0+mSBNhVeiURXeYJG85uapZ2cr4k1RpXInD90EV1EbE5WeCsVC1jYf
	 vlatZLmm0NYlu/l+nhV7ji7OJEpk7MJnpV5fUeiwbPbqo4uv9FAm2Jvtm1aXO+P80GY/p
	 fI/nIipVfmjWhAXkrHpeQpLWsECdVysenXgVRJd4pR8G6Vcks+IWjwQVWd6a8W6saMbMo
	 OAMnCuA7xRixFPpDSzHZVgd5E1YWE2eEPnlrwAa0jMkLrMtE0eo2IiR/Oul6goDFYCNxx
	 XdpjqehudZ7HgAJQVQeZPDvsmo2pfgoezo1ClGpSelOT2S6n5wjQ25PpbfXuMu9hGYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yh7WpsI9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk74RlbF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABCC606A31A
	for <linux-tegra@vger.kernel.org>; Sat, 26 Dec 2026 11:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yh7WpsI9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk74RlbF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7aB1C2978543
	for <linux-tegra@vger.kernel.org>; Sat, 26 Dec 2026 11:25:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=; b=Yh7WpsI98cLSL8v4
	bk5Gofv7jFpuTCZx/4PNEzzIXNHLn5SQlI3Mfje4BCyRKrqYKDPqswSttk4fzXA4
	CX1NtNQ0me1B8CU+XYqJIyuW0wDl11/K4aVDORJajuUwIYLw2ALMC4r3BXrg0NCF
	px6YMjamxcaBDf1TWwbJHAFAxO/HRk6RLFZGmhvv1KJ4EwBvJImVU0fHo1IaEYPp
	aW8Epz2EFiXJpE2HL4RB1ebV+TDLIWtvENzvLhUR+QJsbRaKJuroecL6P3jb8jjY
	Knxg5bNytM+1jxHhapuxw0XUECXDXHrSOFzwzo4fdfgOAXfgpUJkt7oBtThsLkES
	Ngb60w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp0t2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-tegra@vger.kernel.org>; Sat, 26 Dec 2026 11:25:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953fd87160fso715218485a.3
        for <linux-tegra@vger.kernel.org>; Sat, 26 Dec 2026 03:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798284304; x=1798889104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=;
        b=hk74RlbFmkyxVMawMQpPU4xHi55ejcZvMFeiadevBzeR4a38FY91HbZCnNUrc9XaLG
         WiZRxazxpIUkjmQbYfU70MAOuMLA0k+dW4KbkzFjbPGvEw9m57NJ1BUW1WH6uvfUc9xe
         vljndVjWsq8P+PBLuo1GemkvxdCBOZGzI+PKAD5+DnL4xcjfJrza+85rsv3uHDzk700R
         9nA0x+of/Vjb/EvlXWApdujKe1IUZ6cNAzbO2jFuKiGggYS8W8jV91gO8yRS+t+eyQE1
         R0/Tc98RqPnihwP6KaY6wJGhZ1CKVXh8ddMAe241j85Iq9ixWm/LjDxyOujzc6rrMJwM
         AWrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284304; x=1798889104;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=;
        b=2DPDlhaevWst+xnI/cIXI3ZQmhZLyo4csa39OwrK1HpJyjBzKiRXBIHvSwxOEgdVWr
         +Nw5ryFFDjdP6pds6ub22j86k8sXWuowoD1oS3GrNZkbMhdffU7MUe7y3UE/5Z3v8bLg
         gYVERXmuwRp37HY3srwQsR7Feeh0Fi5xVKxPeQENYJb/rKXdBEKhL35v6bM8lzhGxmSQ
         sl72gWpkDlNw2tvoX8kajMUz4yoCMr7RYtuVBtkM3OIvLLp7aSl3bK+kOVHjXbg0mTc5
         5ntcjiAE221AWCwPjiurS+Zz39kvpwwQrK+2RlsLur5QaqfiqxdWTkAhccDl3wThSzsd
         Z49Q==
X-Forwarded-Encrypted: i=1; AL+hErHDkoyYRkKpS6Afc/xwcI6peYPX698Z1kEPLipaPkF9Rd3X15HL6BTJY6Gvwn8FC/0rdwvgpoeKD8BlMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGiiB7FZsKBRHlpJWWdAfcuEW4seRim4mXe3Nv86QZqpcIoLXBl
	OyQ5L/9R9J7oSWk6i2GpcL/nAUyQ61l6GGI0G3Hv4K51Fs3+XtGCnYPp/fE2mYHBXi7OXcqorHJ
	yZ+j3dArphIO8okVEgpK6Kh3GcggMiB6wU9OXK5B/vqS/HnJuCT/oj28pvj61Xmod9Q==
X-Gm-Gg: AZFdTZeusOBAothPBSENzTbNL+cJsJlHbMWSSBfKIpGRtKUQ5iw1LVLSdPUoaqPvla+
	iY0I2ng0lvMYNKT6kOnoieTHIbkqI4zj8b8ll7xLCQ1RlYy4Qm5j45kJQ+DntlmVzwTGKnRoAyV
	I9oWTO7yHaR76ZaK11oJ5b3HbIw0PBkaz1eiIy5CY947P6NfEZ9Lvlae9oLrwJRvMAsieDRXu27
	lOUQ5P8Wda3LMVYMXlBSZH6lG6zEP0PtFuy7QFV9+RGB45kRhGUq0RX1qLAUeiimz3Xcljj1x6G
	7QlsTpPgN0r9uiQDWATDssMGH8xWeYhsybHnkgzH4rMUOQrWwQmwhJkabBL+kshzrqt7vz/Hh1d
	mNTx+z7SmY5RT6pFwpX6SFdmOd6uxOrjVHH9s4+VIVg1AdsOmCFE2JuOnleItFDtBY2Xd99/yA2
	AyJCnb9kRQZqvlVIq0e8xQUBJ6NEdXA5uQXoT5fWRciYqhRw==
X-Received: by 2002:a05:620a:408f:b0:957:74ac:16f4 with SMTP id af79cd13be357-95774ac26d9mr1982948585a.78.1798284303588;
        Sat, 26 Dec 2026 03:25:03 -0800 (PST)
X-Received: by 2002:a05:620a:408f:b0:957:74ac:16f4 with SMTP id af79cd13be357-95774ac26d9mr1982944685a.78.1798284303114;
        Sat, 26 Dec 2026 03:25:03 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:f8bd:c006:5314:1901? ([2a05:6e02:1041:c10:f8bd:c006:5314:1901])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm514432575e9.15.2026.12.26.03.25.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:25:02 -0800 (PST)
Message-ID: <5864ed50-5359-4e02-bdf1-a158305da7a6@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 12:25:01 +0100
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] thermal/drivers/tegra-bpmp: cancel update work on remove
To: Alexander Gerasiov <gerasiov@avride.ai>, congnt264@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Mikko Perttunen <mperttunen@nvidia.com>, Fan Wu <fanwu01@zju.edu.cn>,
        Song Li <songl@zju.edu.cn>, linux-pm@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261225123558.944660-1-congnt264@gmail.com>
 <20261225163434.1344057-1-gerasiov@avride.ai>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261225163434.1344057-1-gerasiov@avride.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Q30zbq8vEPyY5ldRbtpMxmnXkbqfF_M3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NSBTYWx0ZWRfX3vNd3AUlCqWC
 sr3w9w/+XmDKYiXF/GYGlEzduklOH1OLtkChOx0aSpK/8zJbR2rGljMeh/U8cctwCtf8NTyzjbh
 fsUiKSZP0L3ZdWfsTsapekiwAJiRDiLefLCzsV9sPObmZJYmxQQ1LGaJ7wT2eLV+tNOrgRqvsHD
 HQmXuNvnieDHaUpT7RVG79Zed21UqIS30A0rPR0/eaIZ6aXn24io8gBDIK/trDZziSfiJ3CxPyS
 N18AGdM0AgB66CJS5z9uX/AOQr733BDfX8DOhjysbMuQV5mD4g5PN9CgdEQN5cAqhfDh4Wo/FI0
 pn7N331VHDJBioHfVqinr+z4Sg9c7tHzOWFq7AZHjWU+FV63j5TSOq1dmkCbu9qDKm/b13c2YZF
 zCW06qAOAkZO2sYKUYzdEb+On3+GrlUF0npRwCT+DU5aFO7P4GqpFj0Rkp9lFaWMUy5A1TuilZ9
 cNQCkTFRGyHmG6xYbLA==
X-Proofpoint-GUID: Q30zbq8vEPyY5ldRbtpMxmnXkbqfF_M3
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b2fa410 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=2xWBe_leTdJ0asSSGF4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NSBTYWx0ZWRfX4rAiUw/xxsX4
 jn3JbmyCZ0zvgyIgQoldGjS/auHCDdBR7GsxG5vZ40xg7ulECH0v6F5ZkNgxSK+PdNml37Y9tyG
 cRSjK95LfIJeAEpp6AaOtQvDkUF9/+w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1011 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260045


Hi Alexander,

thanks for the heads up

On 12/25/26 17:34, Alexander Gerasiov wrote:
> On Fri, 25 Dec 2026 19:35:58 +0700, Cong Nguyen wrote:
>> Cancel each zone's tz_device_update_work after tegra_bpmp_free_mrq().
> 
> Fan Wu sent a functionally identical fix in September. I found no
> replies to it in Patchwork, and it is not in mainline or linux-next:
> 
> https://lore.kernel.org/all/20260909152505.712508-1-fanwu01@zju.edu.cn/
> 
> That version also has "Cc: stable@vger.kernel.org". Rafael, Daniel,
> could you please pick up one of the two?

If the patch was ignored it is because it did not get the maintainers 
review. We can take the decision to pick a fix without maintainer 
blessing if it is trivial.

As the driver is explicitly mentioned in the MAINTAINER file, it is 
better if Thierry or Johnathan can give their a-b | r-b

But I'll consider to pick the fix when 7.5-rc1 is out with or without 
maintainers' tag

> I can reproduce the bug with a KUnit test on UML with KASAN, on 7.3.10.
> The test runs the real driver and thermal core against a fake BPMP. It
> keeps the trip work pending on a blocked workqueue, removes the device
> and then unblocks the queue. Without the fix, the workqueue code and
> then the driver access the freed zone. The report from the driver
> (shortened):
> 
>    BUG: KASAN: slab-use-after-free in tz_device_update_work_fn+0x8b/0x90
>    Read of size 8 at addr 0000000061e63440 by task kworker/u4:0/7
>    Workqueue: tegra-bpmp-thermal-test tz_device_update_work_fn
>    Call Trace:
>     tz_device_update_work_fn+0x8b/0x90
>     process_one_work+0x6c4/0xf50
>     worker_thread+0x51d/0x10c0
>     kthread+0x36e/0x560
>     new_thread_handler+0xce/0x130
> 
> With either patch applied the work does not run after remove, and there
> are no KASAN reports. I have not tested this on Tegra hardware.
> 
> Tested-by: Alexander Gerasiov <gerasiov@avride.ai> # KUnit on UML
> 
> Regards,
> Alexander

