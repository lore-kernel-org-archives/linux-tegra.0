Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183073;
	b=KQWRA6hJ6wnv7guY1wTOI3HExm00ziw95jDsdNwXBx64xn2qlxGuCffrHe43iI21dW8n
	 Xwwlh108xJwvm6ZvhxzC1BdcHPWZP3ibRxPZaifq1QthbmaSuhEde3iNydQZGHFarmbei
	 g1PHvItR+v7ptXCR5/MhkCGDaqAGtRSSYyysd3s0yrCc6/RqF/bxuGUCDgJ4Xm2sXOkJ3
	 5Jic7EncuSWjAuBrlNlx6J+h1hBa4AOSWNRLQ/3QkVthkAw9drAdFsCAVUFBILXbP8q/w
	 sJ1aUQz5VvyaC3B7Uf1qZ2GTyFvcpKyEEX/hKjYq3WISlo1MOPTLc0TEs7hVT8gWisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
	b=vlUXurDsttn9pC5ygbRAeRMwUngIiyODo/5SlKQlsTQrVKOg2CCZ3LV3tWp58GRaI/db
	 cQp0FCV98ocp+w9qWMV7Cg/FUUw52IX/fXXNI7gKUo9r8NDCqsA1vm4BF5AoSvzNwdGMx
	 GaFHL/JHuvIlIJ0BkJwl7WyfQNX5Yi7uNKXD68LF3GFEi/lBxAHdo/HngFQgSFF5seAQT
	 hj/RKpHmC10fIlXDTP7Rj5fsdmBRaGuXm46gFqrjgeqApuLbvcC2CeWkL0r+7izLCcub/
	 HUtT02uugM52ZEwShrORa4JhOwwKW7Q67eiig70R8Mh79s8tRnNjBXhCZt+T3NYLJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE88606A31A
	for <linux-tegra@vger.kernel.org>; Wed,  2 Dec 2026 03:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b10d24345dso114595247b3.3
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 19:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183072; x=1796787872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=RYYlAY0e0L/Rqnf7ntoA/+/uU8hmDaw5OjKdtpyBrXsNs6bteCNWTOzsfRWJEx9Ly8
         dfbFy8lGUrs951dWtzISN7BxahQ/3kdzqnv7tiSXs30N3NPywWXcv0bpdSOCbx1MFkGF
         onbfWeqUFf5hADvlwqsAl7vnVNKyfcHTUnRc4elyZEm/6pac/0/WCJ2riZb9/YBTz35e
         Md0V32xSqgJ9JI/knvjz0drZ/tpYZ2NXipqZAhMETDGnF2+1i+Vi+wbvI+re4IyELpyP
         zA3xKtnIcPEGzF5GMg8mkRBOIG6hzH0QD+6N+0ex3LAynQXKxKfCQZOPHtHsr4kv7/cB
         ujNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183072; x=1796787872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=opTr67mrFlvs9bcCx+Ydcp+iN/Bgi0vI8gUZD9EcbMw6A5WWeo/goVJNHjQxMjWxHH
         JHM4jLiaQFCQOFI/COPUguEUmRiUeCRFiBb2fGEOdjASVZ8iUmOQQ9opvJKhb9Ra0ePo
         Nc/Ml0T8LHODOSwSOSScUe6Vmna/nQwaYPWiBBbl0/xt0np6G5BdxMtsrif+KPDVMxHi
         d7wZcsOPK0SYE3fmx/sDLnE8JGRrBmBTDRt/+DT5X3/11Jx+JOCCA4d2vB6dTp2Pm+Gg
         Wy5l3bVsbhhoXkrGP99WgD0tqE+1dz7jxFB6BKbIpV/ssUia8VnX+l+KRZCpZLnpOlrl
         SP/Q==
X-Forwarded-Encrypted: i=1; AL+hErFLQNZHh4j/b8yjvuzuhervafziw6ZX3+pGCRLphZpZzTAsDQs78I22YTOoxXHPWcZofQszNTb6aesogQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/FLFE+x4suwLfkJgqQ7HUiftPG+KjqmxWjicVfZu7kaWlvl0qj
	cwd6ANqgf9F4OMNBUthnvyFyxx5YKw0avnC6cfA7YWggB6CsotdDCqZw
X-Gm-Gg: AZFdTZeO/XM4O8KlI95a7AJQQMIiexmYf/3S+iqpokZBP+kVI91jlZuNPOs5cwgSSJi
	s3THXHis1O4aUSlqGhxGs0tEe0Yk4FKG91MwAU6bykWOBF7hYPdKoXYUHbcPgJ63XLxu2kgRhNR
	qt38fUxRPARMvZuIPrONJFA3crPOpdbZmilOAzna4Q3owSKBo6LAo5Z8rljE0cRBcPNLOIpkXN2
	zMAY93P14fKztBA/sSSps2DxuQYGaqhGnp4gp6BKr2gcpmd8qemomMw4XHMWeKowRq2B3CrZMaL
	+p8Oz8oA3xWnLphyKXf89NZi/ta8lDXTb8CvgE7tK+X1MDbVXT37kWIqRmFUffNSesoONjuW1gF
	g38kR/wJIh3Lt+842cvyZLN/G9Z5+MtSSF3YaFBImV+WHR9HhV8986QpzeTra/IF20yA9NPU7ZE
	BcP3euimT3x/OhtSw+vkXVrRbotGgO3VD5gaPia74/iG6kSVEnEcgJutyR4TgrqGu7gclpq278y
	6Em8YXtGU/SjF3V7Ugm1OMW3py/ifObwalFbVpwdwcRERzwjVqZDJa5pUBCXs+flZpKOEVnQPQ4
	LQigtpJwQI9EgY9UiHjKBS4T4UwhVxj6TWbEKPB+ICRS3sbD6N+iHWjv0DCqwYQVFOFEAjXzTXG
	6LFywUMH24t3FqITHidUwMKh0XyrKXtCdmMXXomk9xPdeCWJB
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr187629237b3.13.1796183072545;
        Tue, 01 Dec 2026 19:44:32 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb08csm149614867b3.24.2026.12.01.19.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:31 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org,
	cristian.marussi@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sibi.sankar@oss.qualcomm.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	cw00.choi@samsung.com,
	digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	rajendra.nayak@oss.qualcomm.com,
	pankaj.patil@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	amir.vajid@oss.qualcomm.com,
	ramakrishna.gottimukkula@oss.qualcomm.com,
	jia.yang@oss.qualcomm.com
Subject: Re: [PATCH RFC 00/10] firmware: arm_scmi: vendors: Qualcomm Generic Vendor Extensions
Date: Tue,  1 Dec 2026 22:42:54 -0500
Message-ID: <20261202034358.38384-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Pragnesh,

A data point from a Microsoft Surface Laptop 7 15" (X1E-80-100, 64 GB),
on a 7.3.6 kernel that carries this series (SCMI_QCOM_MEMLAT_DEVFREQ=y)
with the stock x1e80100-microsoft-romulus15 device tree.

Without the protocol@80 node under /firmware/scmi the memlat devices do
not exist and memory bandwidth is capped near 50 GB/s. Adding only

	protocol@80 {
		reg = <0x80>;
	};

gives (STREAM-style test, 3 x 2 GiB arrays, huge pages, GB/s):

	threads   read, without   read, with   triad, without   triad, with
	   4          50.5          107.4          41.0            68.8
	   6          48.6          116.5          39.4            72.2
	  12          48.4          112.5          39.1            69.7

One observation that may be useful: without memlat the DDR clock is not
the limit. icc-bwmon already votes the top step under load, and pinning
the DDR through the qcom_aoss debugfs file shows read bandwidth of 17.3,
25.7, 32.3 and 50.4 GB/s at 768, 1555, 2092 and 4224 MHz, the last equal
to the unpinned result. With memlat the "ddr" devfreq device reads
4224 MHz in both cases, while "llcc" goes from 466 to 1066 MHz and
"ddr-qos" from 1 to 100 under load. So on this board the missing part is
LLCC and/or DDR_QOS scaling.

Others have reported, in the Omarchy tracker (omacom/omarchy issue
18254), a reset under GPU load and a black screen on a warm reboot into a
kernel without the node (GMU HFI_H2F_MSG_GX_BW_PERF_VOTE timeouts) on a
Yoga Slim 7x. I have not seen either yet and am now running the node
daily.

Is the node expected to go into the x1e80100 board files with this
series, and is the warm-reboot behaviour known?

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
