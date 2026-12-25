Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202166;
	b=Vki8xIvMaVriflmWXVm30xbuEpUgjwrNA9SFYCssToSSGCOslTeV1+Xdh64d5r4B50U+
	 ZVjl+8JI6htaKhSFTNEKocNZFGZcaVQCKlqsKb9IUxlHTZoiAuTBXBZLJlZi6pv833J5w
	 KdRMeodHvVnkpaGFPw1n1GLdw2E9EtLj0zvaeLkDB1BjZu7CI10bT+5vyfxdiCfeJj4EU
	 euY2n5CSaJWQRZEAgR5ey+NtiTG6Z2/DLl9Z4/uvMVsZeNSpYvkJt4Pa139HRa+6cqfR2
	 cUgsJPhcvxG1CFsRKltwKkACQXhphNdi/QlVZa7kEHBVelR+mwqUOSkrXpYrIN4iuYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
	b=AI0znsVWKYQktjJHqMUMQXTcMWSx7+t6dx4De9O3ggOQ60WUqcfs5mT1YiQ2tiMcCjMA
	 BXc/+PRPloVAkFRLi6qspFoBov8iP325JTR8ntvDw4GBmVGkinyEFdkWbOvjlBc6V77PN
	 LUo+R4AX8DEsqsHZGTBifGhU3keeJ3EcldpIBWWvAeSCFi2Hwc66RPm3yb2LpgURUPt3A
	 v2bDLez+XzvTN7CKjdSqw0gQTJwfe/f9wl8GbbT2POxgv0cqSpaXFJDoPnWNemWa3MoTl
	 W8M35FPnWLNA4uGEcAJ8Jxi7pNCQX62GMNerxeUciDhriQJHFhfij1vs8iJGb2d6h6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlkZ04OO;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431E0606A31A
	for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 12:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlkZ04OO
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd69954c755so3060741a12.3
        for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 04:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798202166; x=1798806966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
        b=zlkZ04OO/uzvvYwklDYSmZmbRQkBFXqvtrd/HtV9c15fHd4LSXXcgpAHSjA4V21rtn
         9IIERG5HAwQjjkYvdWuftSyr+mgWI4kEnNrw4FJhvrpUQhvSiohWU34ohI8CJ5hFxPTW
         wJ4ay0GQqkv9shRt+0ROM1ofPCkkoqjbYHFJVE4aoOsC0q0nZZbAbHs4H30dFrbAm8b2
         fyJMCnU1PzLS3IITkwOGUeaoDiINu9K1feGXsAn7eC2VALGbV1v8C9gWAV5nYR8flj6+
         lkKETeBeDTEmfQh8bbxmhhn9l11pjiVel8SpKta3N3IJ/j23om+No0ztF+zp8ALLVfOc
         sWzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798202166; x=1798806966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
        b=zagJGUedbg3DXoaFSuxaR/OeyuiJCFR4mmLqVXy0s3xx1FdYwsu2xScAsPACsWVUct
         WdXwX3BAOR6cn4Q/JYEzztxZ+bH2E3s7svXiZqJV/7m+eRXH9IYcs3VcXFz5yZ0pbFH/
         OjxR5yTrYnuRbcvDXiv/TsSz5ZKd/OTO7XUFCruqDHupRPPnUGhBJuObU0IKax7jsyd4
         ZD0lbTkz9SHyTVYgcipzVdH0mzrtH5hfYfhJQ8Ui6xCbdwDKQJAmPDHdacrKntDFUjYI
         fIdSXecKWvlJZKEaTBdZ7yboS4E2gvoRDbkAHvqg2409UV4i5ia4zr1rJqjyln/LXdpb
         fmWw==
X-Forwarded-Encrypted: i=1; AL+hErGGqR8rM87BbJdFe9TUKhMk8X5m+ESPQP9dbHUvETYbEQ/NR2DuliSqNZ7LkbHb/3XZa4JEXqDo5VGgwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGD19bt132yw0vkvNMFpUoiBDPa1RzgJ5m5nXtGD01K1+laAZWY
	yyg/bzn48jxa0psPnZy17IwtxTrxsFH6Au3X32fnl0hmi8ozmlJLD9nq
X-Gm-Gg: AZFdTZeKNlQffvVI1IbjWHVhWKlCsSaT9n8iHcE4M/zLILWPN/8nLtp3s/M/WpIE5Bd
	8XrRQNR22ieGsjOWyR86NaYP2qvUC/IIxpkcadbsxQrevUTuaLX6lFqE/MDNWwRS2rY5oXTMNMY
	EZHVd42AAF6zE9tiRoyZk1Ax9RKB4svJblW1S/kGM/3o4N4D6lFI7Wlbiq5Eb8ikxTTMfbENwzx
	illIDhLPxZIbMXQMlFw+1YbN7LKRpf7BSgUK7yMDUwfDN7vGel6vpLbrlWdsUqSGI1HCg3Nt0hz
	WfTJMK/qJKMCblei6Z6ArXYaEvv2j5o56pTzXH12V3HfmcNy6B3U0zVTBJ/T6NzU3pcJylISGNv
	D4YEDI2gtO1vywjoEC40BiCs8n3olzR+SO11LWT5CeUSPaEM6X1bVlazDqz/jVOWo8jPQE9+rlW
	2710WeAqNw4dgX7TLBoHkY9V1n8ehoHotEw0odh759P/YhlcWDAlzeUhdoiil6RIzJRoTVlMktf
	BCYcV/k29yqViznHVyfArBqlrqgpO5cgJnKosZs0LdpGkdC/mYsqZP13zstw40B27yIYPyBhFo5
	kT1fyAD+HYtI0HJKYFibNjMBlUS3EOTFEyRcW2kWe/FMgg==
X-Received: by 2002:a17:90b:1d03:b0:3bb:f120:3e1d with SMTP id 98e67ed59e1d1-3bbf1204e15mr6228657a91.15.1798202165588;
        Fri, 25 Dec 2026 04:36:05 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4650b67c3sm2192095a12.3.2026.12.25.04.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:36:05 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/tegra-bpmp: cancel update work on remove
Date: Fri, 25 Dec 2026 19:35:58 +0700
Message-Id: <20261225123558.944660-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

bpmp_mrq_thermal() schedules tz_device_update_work for each thermal
zone. tegra_bpmp_thermal_remove() frees the BPMP MRQ handler, but does
not cancel pending work items before devm unregisters the thermal zones
and frees the zone structures.

Cancel each zone's tz_device_update_work after tegra_bpmp_free_mrq().

Fixes: 7afebede62be ("thermal: Add Tegra BPMP thermal sensor driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/tegra/tegra-bpmp-thermal.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/thermal/tegra/tegra-bpmp-thermal.c b/drivers/thermal/tegra/tegra-bpmp-thermal.c
index 5ac1f63e163e..7893c0d059b6 100644
--- a/drivers/thermal/tegra/tegra-bpmp-thermal.c
+++ b/drivers/thermal/tegra/tegra-bpmp-thermal.c
@@ -303,8 +303,12 @@ static int tegra_bpmp_thermal_probe(struct platform_device *pdev)
 static void tegra_bpmp_thermal_remove(struct platform_device *pdev)
 {
 	struct tegra_bpmp_thermal *tegra = platform_get_drvdata(pdev);
+	unsigned int i;
 
 	tegra_bpmp_free_mrq(tegra->bpmp, MRQ_THERMAL, tegra);
+
+	for (i = 0; i < tegra->num_zones; i++)
+		cancel_work_sync(&tegra->zones[i]->tz_device_update_work);
 }
 
 static const struct of_device_id tegra_bpmp_thermal_of_match[] = {
-- 
2.25.1

