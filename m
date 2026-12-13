Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176658;
	b=nt+8Hey2/Eo6IOrk89W5ikm+wXzZkdEh38riWqB14dfXe4/PAQejSG00htS6mYwZ7GMd
	 CsTVCcxk+OibjjEjaVSwesm2Ty2lJ77cBs5P4CBUC4SXwOhdYsTmzHMFv44OSqHQoEzsL
	 RCRfNJFdSHQeE4WwcHknIoP69zwjOGDfA3WFWh40Gtjk/bwlI+0RdIBMaUrdgtbPsEgET
	 74K6bQQ8yE9/AzS0y26CGjQUUNRbrGfVReLQn0K+VIyRxxzo6AlZnMMOmSK2y9mX+lxcu
	 wsC0++7ykp5JvxWWgHB5MGQEyOa1O2adhYZKuJqKxxX9fO3NZwJLLFBWS32g9NmwbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
	b=h/53IwhKlr4iM9YLjouAavfEP0N5fR8RbfHRbJoL4jt2m+VIJZvX+WKU+OSOmviQhdup
	 afsX2ybkp3VF/aS1ZRAdcWeCO3IYVK/px7UKvDxpJ2Yu9hSZmcM3MNtoweFJZP7Ynz7gy
	 kBHdThuFnXz9EiIVCQ8fal9L32Zj5PWq+voOa8NeiYY6zGPEjgWmGhZ6JvmtNzi5RB275
	 lL/izw6tFmnOLuRI4lfS1sOkIZefUx8pu+PnixRuzaKB0RHTfnolm2sw7phFOGZtmBLQJ
	 4uU0ZCItDYlIECLoln+hJSP0DjK4K2koOpXtdKPPABVMHOKCXJlN1ongGuLok/TDi2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtl0Tzju;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAB1606A329
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EAB1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtl0Tzju
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1489003b3a.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 07:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176658; x=1797781458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
        b=jtl0Tzjuskcz1NPP54dbOt9nmZakxRNEy5bH3IMTkJwv6hWHa7TbBxLu439iNiVVNr
         a5ABASgIeICBzbMUGSryxbaVbbtLzN32iHoZKy2vKM/ByCIaHEwhhAynGukjlGB/q7WU
         xTlqU3gYTJfOv3EGvozPb89g699Og+askQ7uCGNeuDGiBQ9LreTg1rwruwT+ITtN5bjh
         PODa7ctFu+wcXcV1IkGV8KePILuYKT51rfKcLJJi4274xg+AsloQcYbHx+fyuRx0qNse
         OwkUz9WDZ44a/ykYeyJuHLcDCro8RNeJBiA9H0ANU/leyjKYMnRzDL3WVYv747bQSUrR
         7b/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176658; x=1797781458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
        b=dv8DVJEfvyAY8+VR6Rv2HwwgblZJoGPon476A9ewaI7q1cUpyL5Y0RMhyVTnGsLHlM
         kPAiULx0RE+Xoz551DVAIVdPH7fUtlaGKehhRO/UUItGCh9iEs1lNPxJLIPriMGHtZb6
         TIbiBjgvoCxaZcITGJsApsFxOmsvab6MxuwE5E/3xeHBDYBzCCjpv3tG4pq7zz3miBlv
         DCV7rs3azUjKZaSPqB2TjwwDg+/3sU7Jp4HLO5iSbo/Jc7uqg3wOeIOkLbwB5JSWWctr
         s2w/+kWoBYCQrNkFmltNPDkITj/IGyP7+s44ZvrtJkdoxOSZAkHpCmtMQlFz5LmljXl4
         q3Ow==
X-Forwarded-Encrypted: i=1; AL+hErHwR9VUgWGdqa/ILWXnt+F2GNQRMLE9T+T3zsRxwvbujn8ljFj3oLHVZUJebonIG7I0BH4H+dhoOUnB6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEZrcDmjev84glSNzw03p5XF8edUHLC+uviSH/iOX9eU+ziFor
	kBj8EeE2rfxt8DuL+1fZbx9N/AAZzlodpvzW8LP6wIfls+wGidKWkowk
X-Gm-Gg: AZFdTZdjD+Pcrt9FxkSVO04IQdKz2+ULqTuSf0qGSYKUWxatpsA2LaDAiGMZ8vQTy9w
	i1y4niQMkmWgE8CJbzcWpuXaGtsyhLh09WyDa8KiIjV9PY5WbvMkx0RczGQqkmu4i0lDf3DOKdu
	NPUwuMWH0Jhofs7UzL32lXjsHMxq/ZzqWLfXpBgM3Q+/ZHRwBY9vtnpyqMbgnhMKMAWArOba0GO
	nd1HYtizokLqar/z/ROlkgSqyaP4YrlLLXwCM87DQ9j3sSIozDUYEp672kf9tnTtI/xwSZ+0YRu
	pFF0aDxKMjK9pff+fQRoVnsqmi7MjuTpGvJdGQ6znrEmS8Z4XeQS+aXFfkdSmWk7Wf7YlCPk9tV
	eg9YopVuHJ3oN9bIVq3FCveliO1kAk1/hW9aRuVWcCuosR8OhOJqxf3Y2ONWCeFNhwuHOVvND9q
	BWihv2tw0AG/Hp/0fCrMPzMMyiY9hxVfXM0T6VrwrVvd0AYm7a4bXCfwBqowmutJNWJ4Kkf3zRA
	jl+uIass9D2hTNblSDynttNvwOGTT3MVKyUpB8In1TVEVpuQpE5aaGjNTAffdv6eulArScqVj5G
	n5dwLzNmrXtdSWaJrcuXu/2gIvhxpquCC0iSB1us5f2fN5pitkUyAO1WGtdMMnClG9ngep/Z7S+
	74Z/d8yqeccfHrWuoze4TLndwAN05+lGr7z1Xrfy6XWe3yyyjZpucoOneRhp8QkiWkR3WTCSMNk
	Yzh8rJyJmiHpJ6WaxOwmEntySq5a68C9+NlFFcRsa6FB6tGfYj89L19GQcTNbpYZhjOtQ=
X-Received: by 2002:a05:6a00:278d:b0:8c0:7517:b9de with SMTP id d2e1a72fcca58-8e9ea7c256fmr2265943b3a.32.1797176657628;
        Sun, 13 Dec 2026 07:44:17 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:16 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 0/2] clk: tegra114: fix PLL_A initialization for audio
Date: Sun, 13 Dec 2026 07:44:12 -0800
Message-ID: <20261213154414.98684-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This series fixes two issues preventing PLL_A from locking during
Tegra114 clock initialization on systems where firmware does not
pre-configure the audio clock tree (such as the Microsoft Surface 2).

Patch 1 adds the missing 564.48 MHz and 552.96 MHz entries (with 9.6 MHz
reference input) to Tegra114's pll_a_freq_table so clk_set_rate() can
satisfy the 564480000 Hz target already requested by init_table.

Patch 2 programs and enables pll_p_out1 at 9.6 MHz in init_table before
configuring PLL_A so PLL_A does not depend on bootloader state for its
reference clock.

Both patches were tested together on a Microsoft Surface 2 (Tegra114),
where PLL_A now locks at 564.48 MHz and the WM8962 sound card probes.

Siddharth Chintamaneni (2):
  clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
  clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A

 drivers/clk/tegra/clk-tegra114.c | 3 +++
 1 file changed, 3 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.50.1 (Apple Git-155)
