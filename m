Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816292;
	b=jD56nEarJwPj/5niYI5lSKgp7LCJiVJA2Qp1la0LMhiDIznywdGW99wXAnkJBMrJ/Y39
	 w2F+eE4ePky68v3QYiekfwcjbbh/mtribT2Ex55kiAa+Wdqnm+WI5Gn5u7Hl1hCIjUuXm
	 Z8vATVgPS9tiyJHUzAlpZaRMNcujYusn/J8/StnGWEEh3TY7GqWpw6mjCral+p6l63cTd
	 xl7EvCGfGuP3GLD/uA7PzBZUaRns2A1h6CWRP3Ke+73F+/YXuDOkR+M3YRFhYN9KUzfv/
	 Ncd4tVt4NSpplvamiHWpu1g9pmBTkOwcsjnkzoihxnzA4ZZi8lsaXKxSBGKdjsnybZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
	b=Zr64/zgNuUDaO/8OdITtpaIqT1sZbinTjgZlAekIha/aftpPOxfR+zq/T/aIA89NPzh9
	 tifIp8rEm67sw6RK1alpFYDYsMlZRPSsMZv6ogzkq4cT0x6NJ82f0z8uDz9GM7hBoT2DP
	 cXEfjMM0WMlckAKjkNh9W/zoPykp/sOvX8y9lR7UB993G41zZqSUTlnHUGeSD2FQRg8ZG
	 BKpR+y03RX/t5dVb4j9Prq4kE3OqrGxKPTLBDq1YqBlOhZlOok3uYZ8i0On6rBAmxsDSl
	 gTUO9L2oLSgZVen0c7nW0/9cfJ9wEWLpUadwlJe4vUxSFqpMJeXapSqdnm0xHUxb9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkGWTeaa;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E9B606A681
	for <linux-tegra@vger.kernel.org>; Wed,  9 Dec 2026 11:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E9B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkGWTeaa
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so5037025e9.2
        for <linux-tegra@vger.kernel.org>; Wed, 09 Dec 2026 03:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816290; x=1797421090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=dkGWTeaaJLpXjcz3cMmtpvZEahj7wg8Asz2OpG7pY3cxrYn7tLEoAsCFRlhikYgHcF
         eA6Ag2X3DrzOWhRs3PeTnu7pgclJaUzZIYTJSvY2xc/YKPLC+xys805h5JP3YbkYmCIp
         Xw7N1JF2nhkYhdyLMuz7UMSPywrduDhuMs3f8AdGkkkhIyIcWL0hr9CYbKXhyXsb2N+B
         IICwGk/lBBqoItpSbYCpJZr4552K1ROKyfZKQjNGbEy7k4uqwoe5ZAB4pRVajOCsxZly
         iGznMAxgeH7AxEm93EEqzt9HSBVRNwtV6b9riT8odmtnu61GXBsc9IuampybIxKDvOoy
         fgQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816290; x=1797421090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=uYZsR/DoVsVG4dtJxI6HPUvpa1hkMGBVyFpup+1gZvH4l83JCmXJMIPRYG/Q/6hAOL
         fthhTISj89fsIWtHo9o+dbXKTYvR+SIUTub/yp6uwGj/6AhnlHEcSYg9j+zyhK0ocuEn
         +GF0R4ThGd888ebEFOyaHUHeMbZDIXTlwh9OJTA6RSOgFXiXMfVWC/9PAIWJvoZxyHsu
         D4yEZZfKLN4no0Su8hTXOMoUYmXKlzFfhuHh6w87Xm+trUdQGmg7sbtoTsXLG53Mri2J
         YXPCu7MuiDdPYq4kQwooBxU+ERbpa9kVq1xyoG5YU+L+Y8jW6YRHvsC+0stg4uG4kFWA
         q+jQ==
X-Forwarded-Encrypted: i=1; AL+hErF/2q+0uX4R1FDNXUSzpPAj1Ymi8vSS8EGOg/OyiLLtyhO56TomncexBpTDOgXX5cXVAJqV28KeziGHJg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9KHs9IBmRO452XeOyx8HAEuqAvF3/+mv/YASqIcNkaNkAEwbRc
	nsrdK6K9HsCJrHozp4Pwz2kwVIpwUNtMqk4arSfrRHoD1xuaHbsEGM6a
X-Gm-Gg: AZFdTZc7k+zZhbQAmXTz63gR/5QSIvj3Vp02xHEWQ8xEH1LAuwVqYt38ZBn0nH9u/x7
	ieexFoX06okFe9M+dI6zgW5nnr1+P8jgfqmn0Ap9t/lZhA7EgdAJQ8kuP4Gqu813K0/1RXnWZRB
	jLRbHwrxnYzfULrsS4qw5OhoygRWVso4uaCbPuPj7rcREIhQ6L5yRSHweUcgWg3oKcQPV/IqRF0
	dxnZTNJrYKzP/quUHcPJdKFrxuX0orDCgAUfED8VL0Xtmt0IFYVaSTgDyDgb54fYX0oNQKc+sG/
	w/epiGbTSyxa+A6UUSLiMz4tm4fkLcfZQyJ7Tour+K98LwuvHyXusL8CebBEJKZwQRA+mq6knAb
	uhDnNOVWY5PKZfJkXMXUT8Ey7AGGio1BzNjKfR1XSCqteYL+3wEyFkfAyrqCfNLBKMf6nkIE+xJ
	V+HuE7tqLY0GejRKSBw7hmVIJM9tbV3UnukEK57k6LKPZq42BFkp/nGdIISw7qkzsLVTm1siHZ2
	8JpWbOnSrfZwYhesMTGp/wlablXnAl4UqqtN6uS9pCmQl0AaWPaoONa6MmA7f5yNgYGEhVlV7Q2
	7+luQyG4yxsK+NsyatL+5WMTejU=
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bc0ecc557dmr39210505e9.2.1796816290087;
        Wed, 09 Dec 2026 03:38:10 -0800 (PST)
Received: from Fedora ([2a03:32c0:f001:923d:922b:1921:2b81:8045])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm25950545e9.14.2026.12.09.03.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:38:09 -0800 (PST)
From: Yuri <urad3010@gmail.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: Arun R Murthy <arun.r.murthy@intel.com>,
	amd-gfx@lists.freedesktop.org,
	andrealmeid@igalia.com,
	aot.lerwin@gmail.com,
	bbrezillon@kernel.org,
	chenhuacai@kernel.org,
	chris@kode54.net,
	contact@emersion.fr,
	dave.stevenson@raspberrypi.com,
	dharma.b@microchip.com,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	gustavo.padovan@collabora.com,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	jeffbai@aosc.io,
	kernel-list@raspberrypi.com,
	linux-arm-msm@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-tegra@vger.kernel.org,
	liviu.dudau@arm.com,
	lumag@kernel.org,
	lvjianmin@loongson.cn,
	manikandan.m@microchip.com,
	mcanal@igalia.com,
	mripard@kernel.org,
	nouveau@lists.freedesktop.org,
	wayland-devel@lists.freedesktop.org,
	wuqianhai@loongson.cn,
	xaver.hugl@kde.org,
	xry111@xry111.site,
	zhengxingda@iscas.ac.cn
Subject: Re: [PATCH 00/12] drm/atomic: Try to make atomic+async usable, and clear up the "async update" helper confusion
Date: Wed,  9 Dec 2026 16:36:51 +0500
Message-ID: <20261209113651.30246-1-urad3010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
References: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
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

On Mon, Nov 16, 2026 at 11:11:18AM +0200, Ville Syrjala wrote:
> The weird uapi semantics of the atomic async flip support make it
> really hard for drivers to implement. Try to fix that by filtering
> out the no-op junk from the commit that userspace likes to put there.

Tested the whole series on top of 7.3.8 (a linux-tkg build: Fedora config,
BORE scheduler and tkg's misc patches; in drm those only touch amdgpu and
add an eDP sink wake-up in intel_dp.c, nothing in the atomic/async paths)
with KWin 6.8.4 on Tiger Lake-H (i5-11400H), eDP 1920x1080@144. This is
the KWin case from
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13834 (KWin puts
already disabled overlay/cursor planes into the async commit, i915 rejected
it, KWin fell back to vsync). Arun pointed me to this series there.

Result: tearing works. Async flips from KWin are accepted (1809 async flips
in an 8 s fullscreen mpv test; 0 with the stock Fedora 7.3.7 kernel, where
every frame fell back to vsync). No problems in normal desktop use.

Backport notes, the series did not apply cleanly on 7.3.8 in 2 places:
- 02/12: the amdgpu_dm_plane.c/.h and tests/amdgpu_dm_plane_test.c hunks
  failed, in 7.3.8 amdgpu_dm_plane_atomic_async_update() is still static
  and has no KUnit test. Did the same rename by hand (no AMD hw here).
- 11/12: the hunk adding __drm_atomic_get_current_plane_state() to
  drm_atomic.c failed on context only, inserted it unchanged after
  drm_atomic_get_plane_state().
The rest applied cleanly, full build without warnings.

Not caused by this series, but noticed while testing: with VRR enabled
(KWin adaptive sync "Automatic") the panel drops to ~48 Hz during async
flips (vblank counter, panel VRR range 48-144 Hz), with VRR off it stays
at 143.7 Hz. Reported separately: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18051

Tested-by: Yuri <urad3010@gmail.com>
