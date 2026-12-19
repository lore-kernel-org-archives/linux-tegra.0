Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720109;
	b=OjoNrctn+cbfHGo3XP1AvlBim8CMzGE2S7Eq/ufVcOFiMO7qxrA2CjUrojhMjIuJzt24
	 OCGuCFDWscDLtjDATmV0jzvATreWcX51oReT9Jso+4Lwri11msgXbso5J9u6SVq9BRLam
	 adCb0TOSzJOsqS0N1x+RiyCrSY1x3IN8RAKH3c28BxGklMqW/QSkCc1yMmbZ7wZpIqP10
	 xZ2XOjeUHLNLu1rHZSKWsCxXnshdub1vdEZaf10pT44G9G5S4x3ta0KyAlrS4uA7G5ThR
	 97mAhfvOugaK+9J4p6nv2XeAQjm7UkBrCPKJ37E4qmYelOVBNMil3MULUuHD3K5sJCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
	b=LtkWIB7OJOaTjNePZcy44GERDKRTW+xrcFQMXZnqNigi1q9rySVWugx51kIKVTGuzriZ
	 nUle7gc0qq1XlV8NuYD05CyOsG2ENBckza4iDsDHJSsk9574yuJbcRu4LBcTldNF/BXXl
	 9McWDPvCE21uMuL1JvJiGOu3x5sh98bEHMsEo0RWO+6mDYUHR++mKocMvVfhoruF5FSWi
	 qlOlIsIqPT+O5nqfNWEp7BK4sAFKwWKlI6Skpfrd1rU/JBGOwytDJo2NcrRW9KgQHWpS9
	 a5Jne53pvD0wZVo3nLOoDpDeG0Dz5Jvvd6b4HIVLaoTa9wWkxnVUSk+ce6sCVdTE3/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pln0kN8Q;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154CA606A683
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 22:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154CA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pln0kN8Q
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865d82bfaecso1975208a34.1
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 14:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720108; x=1798324908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=pln0kN8Qq87uSRXamyvOcW9RxUnSezAExxUkUCdq9WTo3XsPgN4HMPxZHsnHzJ9Dof
         8midLZALaszl23f7rfdyIIbDitmsivc0QV+UBgZKI5RhZf/HubEOhGJv5NyiElsIYfSf
         9PCXzgPNg8D6MMiJ9ubc+OHzFds54Rg/MwWhMiNNhlgF+a+j81E6EqzysqDp2w0vC1il
         Vr//AG3buDNojehc41fKMJl/2p3+uusexMNepF81OttHYnQBzBXql0okPdXQwcnq85/R
         PzYjJBSMX7rrfryQJuTmt/GV12zdzwlGJ1X2k5T2+5iXvguE8E7dbAke7bjebU0kXubq
         /YcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720108; x=1798324908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHKnopgjZEXGfIIhGhFtiuL/uK0k6guJz2+3ENCt4kk=;
        b=YAKds+H1j36hwL9CL/gJ8azszdootAWA4V6YxdYz1m/ggk7zoQaL7KuMkIUXNKUL0h
         juOwsyLw+dEkVctvOk/mAR0jmFCRUGIVW3Uz/fmwZVirS+IjstmDuXoC5dM43Uz0BWwy
         LUiz16Geu8OEwrCWYc5cdaM11JZ5GiUMIfxcNH8STJQsT+TJ6PKs/FM+Wyw3nF6XYgtl
         GJBPns/81EMNF/YaSBOY2cstemDNcUyKswG/ODijo5sQKVoA1SST0kGyPaq6fEEoIXUQ
         A5cEQkUuFhVmvJiPY2STqlfkhXlHAEgn7C6NdEn4T1PN9GI+jJyaLGBDeKkCFIIp24A1
         TwYQ==
X-Forwarded-Encrypted: i=1; AL+hErFlGYpeHHxm39erQqMAhQkeu0WdSV4Ue+gvV/OnJgZjpsUlmiT8hs0LIpGET4L3yocX4AeQiUnt0I5wBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOIegPaByjZDi6EaGBebq77HOJjnxNAHcZRywvXw5j/PEt1Vpu
	71O7Cc32sBq2gyBM8uuhh/Vor4BlbenDR4HF9UI9k702Y1suVYj2+d1k
X-Gm-Gg: AZFdTZcag4cu39I9gvkqXPnERhJYt9qoStkOYyDSVJrFi91JrAsfdzxulqscb0GKB6Y
	XZ+AH+aN44BBIKrmuVvlmpXXSjXIcxL8sc9r39V5Zss6e7ybCUodC2RDilTLeLQVGdbZWvR89CH
	NJl6PmFgs+HFnOLDl1Sm7h81hBqGocIbjpE/yUp9ioTcOpQ41FHaXOcx0kUAF34tujYRbiTSyJx
	X608CXgnF+KOCIAbvaR7nL9Huf7rYwV3r4EKMlxdmSPzw17XpJohF6iRAbQ2edF2t3+hYUnUsQb
	Pr8v61Lyad4T9qF5HXMUVDzIIJGzcGSi7yDYvo8AZ840VPmFavyZqQ4pjyPOkNK/rEqj+CW7mds
	lilJYBfLNo9jK2LOGO2oWXFG78FseU17rHHQOPMts+Si9jLd/yuDg6w4mrb53eX9ER/lOYoS1Gn
	MT91P6d9alMN/tXxh0kK57N1ZDA6GCHE+9U2lyJJTQ0Lx06UKomvqZNBWeVdmW2SmxNvAPQv6yT
	22VLrLrWeC6E4+QwGTzewry2rZezWSd4PrDWacpGl5tH16vMHHXt0gmJ4NpBhDTzmof79gxlgB/
	0ClLoRrclxrdCUDVxIydXZgBMKqM6/qmeE9hVSDMqG2c+oajNHoeg4nK2VRm0M2pfN8CVoLfrhG
	9smZTTM5x7bx7G3gIgVLfIbk/tsll80J0JDbHevU7Csirx8qWZX2r9JUeBtuFTp4wrn9ziwMS82
	eyvygj8pYZBn+1tfr3eahAz67JQUu1OMeax8EOghYpTkXlaxovAfgB+oxZlinBp/ySAZXjldZiZ
	Rbo
X-Received: by 2002:a05:6820:c2c2:10b0:71e:299:a604 with SMTP id 006d021491bc7-72ec8b4369emr1324057eaf.62.1797720107947;
        Sat, 19 Dec 2026 14:41:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:32 -0700
Subject: [PATCH v5 01/25] clk: tegra: do not stop clock change completion
 notifications
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-1-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If setting the power domain performance state fails after a clock
change is committed or aborted, later notifiers on the same clock
can miss their completion event. In particular, a consumer that
prepared for a rate increase can be left waiting for its abort.

Only PRE_RATE_CHANGE can veto a change. Keep returning the OPP error
there. Report a failed POST or ABORT update on the clock device and
let the notifier chain continue.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index 0183b1547f13..cef0361aaedd 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -88,7 +88,15 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	}
 	mutex_unlock(&clk_dev->lock);
 
-	return notifier_from_errno(err);
+	if (msg == PRE_RATE_CHANGE)
+		return notifier_from_errno(err);
+
+	if (err)
+		dev_err_ratelimited(clk_dev->dev,
+				    "failed to set performance state after clock change: %d\n",
+				    err);
+
+	return NOTIFY_OK;
 }
 
 static int tegra_clock_sync_pd_state(struct tegra_clk_device *clk_dev)

-- 
2.53.0

