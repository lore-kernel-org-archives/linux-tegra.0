Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678446;
	b=x/xSxDxBoM5cSbpM8en9zvH2zI2aTcZg2/e+wtZpAfl0ldTqtUcjn/gym+ajuKJBSHOK
	 unDs+21qlCkvzGwvGaLO8kst/KuG4sNL/miJD+s5/lVstVgF9ORjrF0sPGNdbw6F6SUww
	 8u5NyNgJxBDZ1bQrMzFD+sWb9s/LPPrKNzpP36tUgbWl73ImC3jIRoEshraTkGP9RuZkp
	 kqOnvUbmsuElU5ZGRWupTgAUxtOgZaPVXC82aEaqWqUVWa3X3WjuR03nu1JWIkKdZcOF3
	 yPpGorkeOFFVBVhYBC9qu2zLyiTnFjdyGvbrKjtEethMFFWp9wNmmFGFrbyThmFruqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
	b=YIee8ilQilr85w9DBF6OuQtkbVVPLsVBZdDWSlaIDNbA+R/ZybOvlmjrpAGURbUA/aIA
	 FgLO2pgnlCaR5Wn93e5HebztQRBxL4t3ZpTyRMQCH+SRIyYLRtNtAxyHtxcs9N5g5RIh6
	 GzrTCkzPhlOtDd0LweNIl6+rwNMOp/Ycrg34uKzDIFsdbZCy7qyC/c0amca6NZQDxdoVU
	 fVStGaVQdAz81BVpa0ArJaAHzh+NmdRdi6jyR4nZXzvm5iBcHsZK1fWgV2Qmjatjh8oVB
	 Oja4yriffahc81/NRrxAKFyarVVXaRAeu1redqAbLXS5EZaAkf7CT61IID2kXwjFv/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1lBQLn2;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5A3606A691
	for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 00:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5A3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1lBQLn2
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-58640fc199eso2895344b6e.0
        for <linux-tegra@vger.kernel.org>; Wed, 30 Dec 2026 16:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678445; x=1799283245; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=l1lBQLn2euwhg3O5TKepF76ny9crR7gEvPeQ8CnWthQFMdvLkE4ZtbpTztkDLo8T8f
         S+QQDrgPEXUFXbTOvkSAMRXOxtZ5YGi0nF18T5j7dsb/v6Z0aPTXoYf83oNxT1YLPuOI
         8E2Zn53l+O77o33nMlB6jyx+ayXKj1sPD1MP2BtXbEM96E3zMbUZCN95fXDqh8W1Iq7e
         lAcsIxHvIdpXMYhmGhYC1wT0KivksKOIhZz3YAeEw4rX2eSvxSC2gxPVTsup6W4g6Ln7
         0XIgHLUY5MK3LJW/yA6MPV2aZIO9TczB+fUoeslgxk93Ns9/sOYqOBxRpJ8JCPc0emja
         OSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678445; x=1799283245;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pmm211OHvNhL13kNHlLDwPFFCzKqf7hy7YYoTsvTJ3A=;
        b=wBYcVibaA7cPZY2nIMHWStVntQkm4Qawo+f9nhgMLONLgxO/r23dVtBlLlPa9Tej79
         Z5NkTKY+TvBXsk//rBIVneBkwnG4gSCvI2IchM1BVeP1JG5Yh3oVrCSul5cUqTSnBfJU
         aC/w0D9iLW9TH8lb/QNI4t3o9kABEGlovITclljxiljJ3kUUh2u46hw3x1VQ8FyxKa6D
         WHEoZtyA4W9EtcUqpNUZm1omIBXHvannMBh+hqtf6Iw0V3BzAbxAmI3tWsg7i8IwbgcZ
         uVenAAjOlbohmY609hNn2NLEFM9aIELwAhU1PFbrb3qvYAEQ8gLzxhnz+FCqbxnmV0fD
         Il0g==
X-Forwarded-Encrypted: i=1; AL+hErGqrLztWwTJBd6i5Sh7ouublOfuVMkHrThRsk0VKGCAxDSDSyIoLNBf/7aleeZHX8UbnLZCc1XHrcX0MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFkwyEe/+RizHoLtWzVNzHWlH0cLkmyrVOS8vWyJ+wzgc6Zjgc
	zkMPfDmEAlYzE69iVuheMQC2ymqNXOFJelZVmskiCYTai4Dq0xapbD3/
X-Gm-Gg: AZFdTZcQWZLiHHao33WNbAPGfpNzH6EK3/zgSK1aPlw8qM5959NR4ykIxa78MwtqyVq
	D+l3I5qYC5UO3FTggDHtJmkIDxmAaBH4hYQZn6xwzQmz4ev6JbGUQymyEmYP5Qh3Zs37EXQj9+I
	XDA1j8Ononz9GOKfiTl/cGZIvfdNbeRIB42W0OnZb/pjMzsyImg5ZNuVh7QmR9O8R5A1Ak9SGI/
	cNMDO2G9aV38Vo9AohDecyWxrr0p7TWzLEYQyCwUbJV5ErV88HUeAO7g4t9FLyPhxW/b3vd8hXX
	1ds48VAoEP8x9ZWKwN+mFYCvsuCyLQedtJ7J6KRv85WikQiPTZhCM0KwxpDXl3lR6UlFOuqGkjO
	0OtQ2eZCL7kUuARjNpG9X6pxr0YD4IV4gJ8cTictWZ169OBF3cOpef1EnguqN3R627gIGkwZrvh
	cN2hSCQAfyx4JReN9FpuNvxNoWxTNbQIHmObo3YW8UlAaAtNhAIMI0hQJMCETkPlWixfLFlfprZ
	msieOsgQXcmHPxrnFzW4g1nHEGo4mJ1/SAT+rbK8DdOkjhRnxIWWozJM6TNwHh6i2BAyoT2Z/yM
	bA0LKdlaFqVw0R5kCgatjwpChf8gIfXD02bqH4SuVuEUHlLWit17+2wY5AHJxdMJBQsSOGNVaow
	t7pqD5dnWsezrTnz7De0uiwgT2JuqXQnjF+D+v77wcykyjRqs8OYD7iKk2xqBMQBHW5BmtzXYIl
	CHTLCotaXZi0Gx9DqZCA2Ax+iajhY8HsvCMNFVXbaDRZDGljVpxAy1qNm6/Emh+7FXlXv7StpHG
	EA=
X-Received: by 2002:a05:6808:300c:b0:567:f627:67eb with SMTP id 5614622812f47-598ef759b61mr1424111b6e.25.1798678445022;
        Wed, 30 Dec 2026 16:54:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:28 -0700
Subject: [PATCH v7 01/25] clk: tegra: do not stop clock change completion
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-1-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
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

