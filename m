Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383555;
	b=rKC4su9z+p5310uAoqfQLc4oDdGhkfVPuArSPF2EZzAMO81vO1qbw2gN9ccXxUHZuITS
	 YSb3QbvJrJnu8hoGb4tkzG40iRyDeu551bCttf7C4mU+Uoe8GvydNEuVTroPgoSsikYWS
	 5oKld8VmB9fukDTTnoNcbxnvmmiU8a7ULDdPQur4b0eUlf/zmBIvQjjVj99XQaPJXcOq9
	 43yiAI19ssy97PSejRupDh/w8X8UnvSYg44o02zw7+2LW8mZyEkrlM24gTLRv5n4NRs2Q
	 s+waCG3Zcud02a42x924kb1ZHAfiuIH8SOGy9rMTtmaIxpPbO3r0tej+pY3RA0UxAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=t1/y9t/JFIijLYW9KYEDajCXOzgQWCXp41Q1vMcdtd5hcHB+RnZ4fGDEAw7XNiRzRvB7
	 utt/CHemmolUloSbXaZpdZaKN13wbNnwYSYkyafO63d8JKff3pz1z8Nzkq+RxYydqewZn
	 vv030EzzFh+90tD7KjVQUPgHJ5K9Np4NRxwR+V4n5rqVOBkY46aDZwopgpFZkcoXGi2fj
	 pMlXHHjIjQV44dE6sk8aZFV0Vhb26KMDTO8dCQcJM1OycwkcvclG2HJmz+EpGWvcio36r
	 Fo6h0+O1Udr1BTuVzR8b8idKke1XhoDU/5lF1U5Q7jryVWydYrgzlhyoA7iWx7NEajA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4phbtHo;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBB6606A32D
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4phbtHo
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48ed0b68895so957904fac.1
        for <linux-tegra@vger.kernel.org>; Tue, 15 Dec 2026 17:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383554; x=1797988354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=x4phbtHo3rCg/nlTqNpb6Co8XXnb3TpduBrcjOme91uqxKO1exXBmUIAtV0i4fbD64
         ttDiDzD1Cg5jcMSNYqQIBqWdF1nf6uIHkN9mJnk/b8DqmefwKnFwlJcZERg0iDbwNTGj
         cmEk3Pwmvakwx1PSWFAJZ7yOkx7A38lahxkBUSH2Mljl8qJ4ZUnsfnHr2+g1HwT1N+6K
         ujakbSvYgw7k2Idg0QeNHhsYsDkNjOLFKPe+9mA6nk7dbdmCRD9fZG5hMgytyv/qgZqq
         Ol2TOt0SMhzz4PWiuUgZUfUi/oZSbzJhd9D+gn435pikI49Cl/5qQXP2NdgP7KMrSjV5
         1wEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383554; x=1797988354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=pSt5mq9PDaI7dotA/dAJiRpG2U6bJzmaYEHoHHZL6/o1dN249DcweY/NcD4gLfT8js
         F+4TfS9IniJM1ysJAQWHpVoRCJSH7I2UTl6Z/i83AswsZ7X2m1Yu1WsSsIqS6FY3xKwy
         QWDe7xNMYGq5K5g/pPFGf/2lCSAbWw1m8HhBtXhkpgRKtQgVph41ePTAd+BOE1HdLzp9
         43cVnhQ2jh5SKwMUKytfm2/eg1IOO6997eIusZJeiPK1UN8C6O+HU7YZvJHphwiV29Ui
         U4tSqHF7622f5m5yd4YnAMhi0x/uyKtRtr/HGmbCNZxfDPm/CKuh5IxPoJHH+tIejqr4
         /E0w==
X-Forwarded-Encrypted: i=1; AL+hErH1lpmjQFhirSIouIX1kRnMG7Xa2l83RT0mdHzYvNZKVCNNR+ZSczFGiPIRwSfQJyhdsw4Nh96tN6+Q1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUJqXtTba8Gs5BkrXD9jsgSpFq9nfgjTz7l1PV4JUfbcGiNuRR
	1ABvV2kOv+82fdmVeaFT4KOX652nRqvmrr7L1DYUzQdIcVEV2MnJ2Pky
X-Gm-Gg: AZFdTZeCLS6FXE7y1Z6a5lFDiR68fPoW6duWzJjxDW83ieFIEtAKTrM2wM/ofKaHrEi
	x3+CIIsA0ajs43qMbz7m7ZPVbZv9RlmEOAHJZLc/7AmeZfu60g2xiOxi1qATXNwQTC69S1GA1iX
	t893UStbCdfMW+vnN1IKxDI+5uoGtAj37Ms3l9SRCf9Qr7cuGugHHIrwN6RPtzsfcYlTwwCGUQM
	Ha0sgCUIsxbfXVUEX5XC1ZW2RQvGRnvWK7DSTaBEBKGYyuhaQuXWF9xaYqgejBqUHSAnZDpU+13
	U37Rh9ZfcnEqD0zG/UuWS7iKtslwH/tF9nURAnC1BE++oRmDeUIii3s3px2NsGdEs+CL4YO3ikF
	BUPrgSGWIgEsIEMpVCAxhFoD/BwE8J/EQHCMPvl13bED22zzwv5KyIqmuQaeFmwhsntXxvUgZsq
	99i/sQ4v2CORf5Dw+CA1PTC8Oz1ksI1zvZ1K2jeUbBnPVFcXtv+ihmQNUF1riDGVlz4Di+BuxEq
	RsJkyme5QlBsemq9+rRWORg16FQT9cDvuZbXLLM/1fuvTJP4ficpBjUZX66Pme050KSl20gHvdz
	SLchAgnSCIicC10K8MLrYlnjLU8wxSxQhecxMLRPZKE+NNB7V5FhmNR5SGFfnW3QHxrQ4bL7DaO
	494OsSCiXx2kVvRUwY4sO2km8UEFJlW3cDyBnUK+jifiOdlfIGN8/YScieZzDrNGTcVj/YETf7Z
	RHPDtV8xWKF2yTG0dYa7mcDtM4uFeacSQb6syo7znbe4Lccpub72SZlURVt+wsYOxVAD1T6LzZa
	Tc=
X-Received: by 2002:a05:6871:5293:b0:4b7:1343:cf37 with SMTP id 586e51a60fabf-508c217e880mr1368926fac.18.1797383553763;
        Tue, 15 Dec 2026 17:12:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:15 -0700
Subject: [PATCH v4 04/20] soc/tegra: pmc: unlock only for a prepared PCLK
 change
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-4-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a PCLK change, the PMC receives ABORT
without having taken powergates_lock. Unlocking it can release a mutex
owned by another task. A nested change must not release the lock held
for its caller either.

Reserve the change before locking and only unlock on its matching
completion. Keep the rate cache up to date under the same mutex when
the provider reports a reparent without a preceding PRE.

Fixes: e57a243f5d89 ("soc/tegra: pmc: Query PCLK clock rate at probe time")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/soc/tegra/pmc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..87f2ca6cb720 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -451,6 +451,7 @@ struct tegra_pmc_soc {
  * @domain: IRQ domain provided by the PMC
  * @irq: chip implementation for the IRQ domain
  * @clk_nb: pclk clock changes handler
+ * @clk_guard: identifies the clock change holding powergates_lock
  * @core_domain_state_synced: flag marking the core domain's state as synced
  * @wake_type_level_map: Bitmap indicating level type for non-dual edge wakes
  * @wake_type_dual_edge_map: Bitmap indicating if a wake is dual-edge or not
@@ -499,6 +500,7 @@ struct tegra_pmc {
 	struct irq_chip irq;
 
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 
 	bool core_domain_state_synced;
 
@@ -2593,15 +2595,25 @@ static int tegra_pmc_clk_notify_cb(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&pmc->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&pmc->powergates_lock);
 		break;
 
 	case POST_RATE_CHANGE:
+		/* A provider can also report a reparent without a PRE. */
+		if (!clk_notifier_is_prepared(&pmc->clk_guard, data)) {
+			guard(mutex)(&pmc->powergates_lock);
+			pmc->rate = data->new_rate;
+			break;
+		}
 		pmc->rate = data->new_rate;
 		fallthrough;
 
 	case ABORT_RATE_CHANGE:
-		mutex_unlock(&pmc->powergates_lock);
+		if (clk_notifier_complete(&pmc->clk_guard, data))
+			mutex_unlock(&pmc->powergates_lock);
 		break;
 
 	default:

-- 
2.53.0

