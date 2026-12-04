Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394638;
	b=jIZRC5nEbWXRGGdBftCL2Tbjz0buAgnDwPWtUq68VrR4nzeHPfZtHemmAd1YVaWUcvjb
	 qwkXJZLxDmfVwniPSAxPyxqoAUKv3rGVsJyjcdDgARYV0omT7DskZy2Yj1blgR3kbM8Zc
	 5XsOwYSECzJ5GpGkgitQCh1/QWErmfRMNfVUzSG4InrcfFBjQUvccHrJGEK3kqXh6ul9k
	 qsGsENiQdRdXT4n3akHg24Igd4FXi0plwfL5dkgdM7/69PyJtFyae4kHo5TeZDJFp/+RK
	 m+lPqemgzUelRltzfNSNMOzW/Tv9bKcw0zuw/46QsosrTcltVXe5p8ojcVN/4FtCCxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
	b=5pvP0erXHJ3zMpF0UVL36wPA+/3nMh6XrnRXiDf8RE+lcyIZ4r70qbEgJ/LckvPyldm7
	 Wr/PUpkTT5COZI9JpODH2tCwdckbJJ6ty+WsCwtzW5WQknMs0QscdVveaCZEkvODX58u6
	 MYzWqFXLURkznplj6lhNQeZIzdaYW53UPYipg7NJsz6vQatvvnWOk8TfTys3C7obYNUwD
	 5lkqiIiAfFYyzD9SFEESz2YRcrDYcnVcr4jziIZU5AMypaYlboOWA2MbTDza6Zp2cxRJ+
	 7C4NXRPKMX7ae+LHNC7WGqkDPlJq5sU2bY40cQz5TC0xtldHX2dv/XmLEBjnDtkywOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7544606A330
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 14:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7544606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so16031885e9.1
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 06:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796394636; x=1796999436; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=cYFZmq9w1INQCwdMvkeTeqXADxw2wGiITsv98ck9oBLcfFCs/c6UwseUlSFrQWSStj
         UvNtNhysoIsMy8lYeZEvQe6KV5DqDx2i1+T/hjBi2rmo92Yclcs4pbjUkwTlmXHZs3mN
         Se0fgx3uMEuA3AtyTTsu88JZwiY85oHb9eH85Zh9v9SVSlTYMYeguAS+RXlq+dGtj2bh
         iqdLrkaitMZfatLUq5jDa00vuQ80FtyXPN7cuBhKpkTel92oxTZixZls2q+0Me1a52ED
         7aai73xqtWxVNYdMzNfqC0klGI/LU5T6msZIlpsAwNiikNLnfUWJFKr+LvoYy/iixKzt
         rhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394636; x=1796999436;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=oS7dLMJKtMw58K0rhV9jtjLhmphCkc2lnNYjpjiNEsgUTAT46XhLGAWsbsUCQvjWgm
         YNQ9TyUA6o8rbtH96dRZNmFbDFzrfzKJOWn5oqfef9IKjOwIwEq6qYAzo6GwwjO4CAX+
         KlhjzbrUjpt265SKbkefW9CeV2VQbNp4WcBc/zATW9JjoAJOuAFBvjNPzvncuD3g9H/z
         yzw8gBvX9BsdWbpbM8UQ75OVBTde98o0Z+HHKMLpjuHKtPA6DAMGOhsVcVlIcFgJXaWg
         MHmm06kHNJUgz3FIkFHoWQfXae9kaeZbaFP+DXVb7nGmSXLoxrEkI2Rc60h5UewED7FR
         z70w==
X-Forwarded-Encrypted: i=1; AL+hErG+ry8ydubKhB0GeJlnH53cNnfTRQGAhcErlcyiXvm07xtoVkES4D9wktK9NNHinImRfwnb33D8qiG8Ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z86YI3cFhMDFzrl/zCeAfM/zfOXTGtyRySWGBtgi9t7u1R/PTbK
	7EWfmCe9sAn5W387yk/U9XeEybppraPkTGVsLySDA0XMpJP69cplw17H2isdzL9JJVE=
X-Gm-Gg: AZFdTZdzfMGiTClXxho1js4SuFLYUfRzD7ryIPWYTwI1b8HDh4APIBxczP5sv3mNJkW
	cVJGPvbJyiW8ByL1w2TIairP2MyzE6uaYyF7Ffter6qkeYznDSmrdvEhFxn0OYTmvp1cUdlu1eD
	hpv7f53atrhYzXMfV+jWFwk13wENXSxx7c2WR+1mabhokex9KoD2yIct2bclt0u4Ptqn2G/OfxK
	DiPNksKzg4eDmEfY6V4GQhreMJyuUkhXtrzQVg883Ze9OtkQ3+O3N3bhNeuPsPWsdT5I1EWXVfI
	8MOLcAF1MvMGJl53HcELo7/3SivI6y9R5ODM+sN8jZ7VRSvcBX+uZwPcw6AS/8YBYKYPeIh42bP
	Agkub7COJi42sg3UQZe5e8Sz8079E9ALLusMKq2S4AyIiEGVbxH1vXmt9cQjRbSu/IVt5/dmhdf
	ZHe1ctVCLweDHPH9BGaj4K7MoLO+yYacgQSATC+azzQVlMzwC8Y5qOHqTrFrHZKPJsDHoPVOCDM
	avNHDrNrdn8IBUSBJbOV0ofSTaIm8kvl82G9fvLHv79834YOUlFDyrtjImR5cwO32f9WEIgsE/q
	IdbAiRBGgmzaZ8lr7PUskRzo7cp/KUtz5w4BRs3e8xA6coWKJA==
X-Received: by 2002:a05:600c:c4a8:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbeb897287mr47963035e9.10.1796394636158;
        Fri, 04 Dec 2026 06:30:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm152800635e9.15.2026.12.04.06.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:30:35 -0800 (PST)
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
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister
 on provider failure
From: Jerome Brunet <jbrunet@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Rosen Penev <rosenp@gmail.com>, 
 linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <axK0ZvI1fnH-XuBL@orome>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-3-lee@kernel.org> <axK0ZvI1fnH-XuBL@orome>
Date: Fri, 04 Dec 2026 15:30:34 +0100
Message-Id: <179639463448.3916230.786064231456402771.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1397; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tkwp4Qic/ZQCAg9aNkqmuMgteLajRnB5AwWqCdn4Srg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlC57oMXO4uu2V59++cs+nW+7d9PvLHTGvmrImp/MY1z
 4/N+Kw1paOUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQAT2ZrK8M/c6XjKqXMu6S1/
 s91W70n5UmEz59JVZSV/ueMbE/nW8yxg+Mm46fiRN3UhHIc/z14m1fNC7uGO5KUX2HcqVp6deUb
 f7zQ3AA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-04 13:41 +0100, Thierry Reding wrote:
> On Fri, Nov 27, 2026 at 07:25:26PM +0000, Lee Jones wrote:
> > tegra_bpmp_clk_register() registers every clock with
> > devm_clk_hw_register(), and tegra_bpmp_register_clocks_one() records
> > ERR_PTR values in bpmp->clocks[i] whenever an individual clock fails to
> > register.  If of_clk_add_hw_provider() fails,
> > tegra_bpmp_unregister_clocks() unconditionally dereferences
> > bpmp->clocks[i] and calls clk_hw_unregister(), crashing on any error
> > pointer and double-unregistering clocks when devres subsequently unwinds
> > on probe failure.
> > 
> > Remove tegra_bpmp_unregister_clocks() and rely on devres to unregister
> > the clocks cleanly.
> > 
> > Fixes: ca6f2796eef7 ("clk: tegra: Add BPMP clock driver")
> 
> Not sure it's really worth porting this back to 10 years worth of stable
> trees since there's not been a single report of this ever happening. But
> it's also not a very big patch, so might as well leave it here.
> 
> Brian, do you want me to take this via the Tegra tree? I already have
> that "clk: tegra: bpmp: Do not cache the EMC clock rate" patch in that
> tree, and while I don't think it's going to cause any conflicts, seems
> reasonable to keep them all together.

Hi Thierry,

I already applied it. Send what you have. I'd deal with the conflict if
there is one.

-- 
Jerome

