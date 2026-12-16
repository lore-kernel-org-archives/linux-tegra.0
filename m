Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383547;
	b=eqS4LSFPQW9vd2VSh4l+oRiurXoTniD7fxRyiqaz+sassZQ+D4Y8ood5kBjiEpInhurb
	 4oRWGdl2qcIBCiYssym/qGksiMaDvvWp3zkKS2JyAsUwjIXSPewOD1OpBrHV+OaQgp982
	 0DLiywesU471YDRoszYiIM4ZIVVbPXI6ZGWDnzyDG5EoeM+72NsphUGp/u1J+SqAHJy3d
	 eDl3vJeGCbapSAPMGJF5+q5aiNIuQMNU450rj6UeFKMuQjCDyggdST1EOZP7fjyp3envW
	 OfWJgi+48E33i/n8jGR46u6dNfULqIDAATGBnSNGk2Y/+sNLeLEsqkF1GZmPsYkO0kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
	b=up6VEsW2h+2VJEe4HGwJymiAyda48nuz4Nk9It+DUhJHWrie3BM8G8y+jJ23FRWOlIYK
	 RvH5K4tSvH44z9n+FV8jS7+0JvOpjA6Mj9Bjj/hIaz+VwZHsLTPzRY1j/AMSYRqIItw6J
	 kMf9k1pApXDv195s6mfSUP+CRUqX/rbUSfYYyvvQvIBCvNK49XeojSCH1PuFLPNyfuKG2
	 4hNGfGWnilIzpXopIRrSCa4+lXpkctZzQOHAspvyZNu49smyXJi9pLG3CGFpbv6/TNRZ5
	 smQsQPdZcBNXgVNaIvmLFxeR8OROa/pbZELz7fLDhY6meCmj2Iv3bQZeoZDY5EXS2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KF2QlS1T;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122E2606A322
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KF2QlS1T
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86103aaac12so1101424a34.0
        for <linux-tegra@vger.kernel.org>; Tue, 15 Dec 2026 17:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383545; x=1797988345; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=KF2QlS1Tk5IVLQmsRmRbvlgJXx0qUqilpVU/hU6wyfE22YuQYGJW/ukywS5/tO6LGF
         Jd+56+pthYC5yBgiIbrjjDLK8+WStV8HIWKFRQKJdxXu8sTn7A+4CyJ9ckw6UWAYxwgy
         rCWlXX0To75StOXDnN0uMFQt3v4Vs8egrPAgrMh3MPsWAm7vcXcGpWShDnudNW76BLhX
         BTVJCl9MMDw5U2P7EJMB0SmSwnqBLUIO7XOhQl0hweAp6UnNhjjCT9xNgODR1xPCdlHQ
         LTYCoTPLXqIrsAiMldg35++91Q3NXhE4THeWUZ44dKHl9/BByVfbnVpK+91rydGED/di
         +N9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383545; x=1797988345;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=QofvTG+5hax1a3nYFQMMgcbKx3ej86mFlNL9fdYn+uqw/DRV6fOCdeJ5useTp2TIMb
         O5/8Ah5nDQfB7Nb6g9XT5+ucgafBq0i2R6f41ho6T7D062HkDG3BTwbuwxoBipoAtBsR
         uWGM4w2jta2e+mVY5CnBSR1KMvmVgqV2/O2NWODqA2w3MIlIeESTIFLm7RL3Fx5owMB1
         rbqGJONNI17FyQqb44aK/80EJdvUCdfK304rrUH4jvd8mBZ1mbYrDVnExiV+QjR2/6+7
         KDMMpe59rcfIQpaEgiWTxoL0MNpJkXnLM1bKTAZXThgkjihBB4CaiAZQZmUmg+Fc6QTU
         7IdQ==
X-Forwarded-Encrypted: i=1; AL+hErEeWM7DMa7by7eLHJ83BEu7esItyPjNPviKUtNhictg+UiEGYtwdTYR2bvsv2RrpxEDr4wqSgOHxFlkLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/1qpWEizgOB0StsNaiHmFS1KNYdvd+BK2jCWF11DdbjCDNGcR
	A7OncLNByQVaW0lo+JMChlZH55HSoXvbSZjREhLYqLQ0Sq0EFvmv+BK9
X-Gm-Gg: AZFdTZcbqwlk+Ox4Hz2aXTzGmaG8c8uwZTv2kDKvyUAqixCVEHJN1XUfULRQ4gzIT4E
	3hiztbdMPPK/mgr8/H0gZhR/tXU15KMDaI6gQbkmGZn9HwHz7xu2gCE0ThlFsuc0l09FxmjU9aZ
	E1WgIU72i1faZ/9ZJ2RWU25Jioog0Bi85fkNQ67tLee/Vg4y886YS7aDRYQpu8Srfd8pquqHkcZ
	Odu6f1r9Yx7fPXJRvbCYPvyLkUKUvyED474js1YBvt1WZQMMhP37MObUb2RID4HnxFuvJlDognj
	kqn1vm8m/dHOYzNY6hRnGfzXjEXanMoneyoz4xMz/bbB92Gou10Ua33e7QxeaDKzzV5euPiL6ne
	bgT4vdP2gOxhTQBKBVyXR5k9mqVBssL38tH1ck0ZfV93I1Y7HQGgogeimPlF9karVCwOdDYw6fc
	wjONoYVo5B9GL2/JlvKs0wc0OHZP8KZ1hzdWU4rZTdXkfWwKgTdcdWP1pngpKLp6QpNrIIU9jaL
	sDO1B375ZR7VBKYrUgrJLJnEGVaOMApIybHbgH5YJFc2X6ZEZRUsCitsfkZhOUiv+bSREjT83Om
	bjpG79wXmqU5uF8Fgg9F4MiRDmnzUEwbP0pcGHp4R065HkpYyPsO0DAQ+NrimQsXcOKhiU2z2r/
	6nCCm3i2G5j4OnrfoAOxpWNKICA/OYjsFB89j0P5wEGYSXx8KOAndrD0FS//U6iGA2leyDjsqSM
	yxZ4fqsM3VtbIbMhPD5QgBczNGJfhKV8uDX93LvQH/+E1BBbjrTxnUPf8gI9VN4MOQEivPqV+cc
	IM=
X-Received: by 2002:a05:6820:812:b0:71d:a6cf:9dc9 with SMTP id 006d021491bc7-71fe3d5015emr444671eaf.4.1797383544950;
        Tue, 15 Dec 2026 17:12:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 00/20] clk: send abort notifications when a parent
 change is vetoed
Date: Tue, 15 Dec 2026 18:12:11 -0700
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW7DIAwG4FepOM8dNllGdtp7TDsAcRq2hlTAo
 k5V3r3QHlrtUE3i8mP7038SiaPnJN42JxF58cnPoYTmaSPcaMKOwfclC5LUoiSE9GMnn8Htv+F
 gIocMxs4xw4JgO1JknFZ9j6IAh8iDP17wj89rLtdf7HIV64Y1icFGE9xYvwr6XOHAx1zHo095j
 r+XcgtW5l89ykOgTrWoURMN7n03Gb/funkStcdCN4pQPqQIJLwMxFq22HQN/qXUPaUeUqpQrnT
 XHb4aJ/t7al3XM2Ymz2OLAQAA
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-mediatek@lists.infradead.org, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
 Doug Anderson <dianders@chromium.org>, Max Schwarz <max.schwarz@online.de>, 
 linux-rockchip@lists.infradead.org, Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.
Ingenic DRM unlocks its pixel clock mutex only for the change that
acquired it.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Serialize Cadence I2C divider updates with clock gating and resume.
  Reject nested changes while a prepared increase is outstanding, even
  if the controller has suspended. Use the resulting rate on POST.
- Pair the Ingenic DRM pixel clock mutex with the change that took it.
- Allocate the first change record alongside the notifier chain under
  the prepare lock.
- Rebase on clk-next.
- Link to v3: https://patch.msgid.link/20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com

Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (20):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      drm/ingenic: Unlock the pixel clock mutex only after preparation
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                         | 308 ++++++++++++-----
 drivers/clk/clk_test.c                    | 539 ++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c            |  23 +-
 drivers/clk/mediatek/clk-mux.h            |   2 +
 drivers/clk/tegra/clk-device.c            |  28 +-
 drivers/clocksource/arm_global_timer.c    |  12 +-
 drivers/clocksource/timer-cadence-ttc.c   |  36 +-
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |  12 +-
 drivers/hsi/controllers/omap_ssi.h        |   3 +
 drivers/hsi/controllers/omap_ssi_core.c   |  32 +-
 drivers/i2c/busses/i2c-cadence.c          | 101 ++++--
 drivers/i2c/busses/i2c-rk3x.c             |  17 +-
 drivers/memory/tegra/tegra20-emc.c        |  21 +-
 drivers/memory/tegra/tegra30-emc.c        |  20 +-
 drivers/soc/tegra/pmc.c                   |  14 +-
 drivers/tty/serial/xilinx_uartps.c        |  16 +
 include/linux/clk.h                       |  81 ++++-
 include/linux/notifier.h                  |   2 +
 kernel/notifier.c                         |  38 ++-
 19 files changed, 1035 insertions(+), 270 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

