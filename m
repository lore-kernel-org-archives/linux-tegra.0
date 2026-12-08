Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763966;
	b=16lG96+ihk86j/j1D+WcOBpT5lxNVJE8GKpTFpc88daza2XIcgAD1ydvbkdUKDkgiYyd
	 qsOMau6WdsshqnCkMV7l1ZAGocibpuMdeqCG9/JY6GIJJbOi43xI7CDvbC5orgyZe4cjL
	 AHUOHLny82B0ny8PTiIXY45PXO/2DUcIDDhVZOGYrWVWIsXqKpCrUNDgE6hxA75LZLr/Y
	 y3pEC1t8lEb84SOaC3FpjI5bfeR3L0MVIuYLGPCkM6VAZsV1rW0nkf5LJvNtrl6U77LRo
	 WwW9+DjGQrJeaatFVDNlOJuD4vDEH5aHqCIj0v7m6eYEKDzizJCN3LwzVtPPP27mhwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
	b=aEM3dm10BFNJuzTzvNYW+USwfDW08y2SyK5cVZy2wojz226HnDety6/sK+mrfu+LgsDh
	 xUvNUiTPHPY7mI/HevJ7xunJ5VO1x6ulLNQ9DIerv7AtYu8Z6sb4SQeK7qlOU7NLqpJxX
	 cdZwACiQFEeH0WBud0KS27oqdVZyPszSH0kBqBM3PVpiwOYVqC+oCR9PgbsRGz7egB6Q4
	 BQwdXSHZzfT/TgNEdQWzde3Njs3QtQ4W3P6lZM2iOl/rkSte9cHM+JPPwfLDCb8rGHRyK
	 +bNAUFps8i1ANQM2u3T0+0nCdCzXyf2e/CqeYsNr5JVDObr3yXqwetINmntDfeU6Xjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="d/J3KZB7";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF2E606A32D
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 21:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d/J3KZB7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso2119015e9.1
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 13:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796763963; x=1797368763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
        b=d/J3KZB7pS31AfY6x/R0t/kPzRFwp8WuZ5WCQzcuUxHiRY2ZHckqh/a2IuUk3lgflg
         p//Zm19I1X1CGUCq37b+Lk0H372Wazx+MbxpvzfC/Rbw3FR06cuOZ0JvUQaQQLICgeUj
         czs1qn+sRV0l66/OA0ZtFuihicVea3/mYnhswl03uf3GSxOsa+JEtgnq+VzYO5ToSAuA
         B0tRVu5rqvZ4q6jtrO5mIX1i1XEt7f18WI/iagasiBfkVoy8NB0HiF7qQzsixWdcFQTc
         rLursBvtJUww1ByZdyss5q4Sz4P8xMUk4ccIMKEyIaauQHTjELLWbCAmujxvQbPPfWcJ
         ayTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763963; x=1797368763;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/3GkkPBFv2JhtEyebmK1AyPVvARnXVxldmh2UFOinvk=;
        b=BNSJWYXN7HasuCiXmSxRDf1CIN9rKkaAfJI4nrgESYFmQjEBdTHNGuqHMyvHWbUjQG
         7kXNNDGtXzCGA4hIXXhzsnsyLlNO11oVP0KERebOqq8Bx0/k6fqHaZj4tpNXRCw2vvPY
         gLtr+wN+qcUk8jtUTMjMcVFtTikDbiKHET1y8uc/+D8rhZq6X4S8g3eG32oV+l+y1oJH
         6x35MjwMxnvCVeo9MEIdhcr0VWfg2pzfaK9hSGx99/sROO2w6z5T9XDyK7lSwRZgyVzR
         WJd62txUvUpbULRcvVQYNJAKXYGHKzf6kQgqQPS73QXYbOENdfFfvLhmvfbnfeAuMA8U
         GjwA==
X-Forwarded-Encrypted: i=1; AL+hErE9PZSxk9BbMtEgsuEpQIWA9z3f4AbdgcIn1mTddkwV7e27jimBaTOcNR4c9sHAhfoWmNjWMym0KCZ69w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+7NaIopGvsDYkLMxv4+Kok8n3xyg3K7CLjClJKmnPh8rAcsCkK
	YBeJRVcdp6iPfw+xWngpAY3NpGC5j8H/kz76+TVPYoDcHZ2l4PrCyUg0ul+7iMC1b4E=
X-Gm-Gg: AZFdTZdpqRNwtFALB5ZS4cSBnisXWf6xJM/zeYei9dQ89Ur/enS2KQ5qfhjuE67VEA7
	HBLf+DaP+h3PLoxbC15tzRBX5tT4TxNYql5h7ahvwWNwz0eaLijv1qVJ8PKHcLWf7YqW9Zq+3VC
	crZpMfPyUi6r9JT6QR3afwVq1rB2Cs3VKemK3JZaGgtDH6K9MwSiQ0aaH3nidO4NFOBzLp/vLkb
	i5OBwZVyb3lyYM1tJYCuYpt1aJC6StiZtxAcNQzSTZcp2h7SIGkr9rVAwG3QCMju9OcyYKuxduP
	oaaOsNGgfmOV04UjZ7DAoYoruElCPeMkq6SJfIueJMB/rgzKND8k0BT+TavqHequxc8P5v3dhHp
	QdEf81sBHFUqTWqcfrDVJsPmx0HLjq8gPuqOTvndZfZCXu+qjgpSYW1WWTiaQHqROumk/qTLXPd
	JDA0t7m5eIfuIZ0IE0nCn2wr/PpIqKfdb132sw0xEnrdtVx1O+vSW7Ppln3z2tTEkqWhNrbgKmh
	zo7qHS+5rJ91i+j0foIVnoRXBo+dhWhWnSDcZszieT4Mdn2KewTTSAMA8rJdNMsTfrTvOjyOR4f
	r8ebErw810sofbs9lnO0VTqEYOk9UWv+BA==
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr15313845e9.4.1796763963230;
        Tue, 08 Dec 2026 13:06:03 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02a338d12sm1456068f8f.56.2026.12.08.13.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:06:02 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>,
	Tapio Reijonen <tapio.reijonen@vaisala.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Frank Li <Frank.Li@nxp.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH] serial: Drop __maybe_unused for device_id array
Date: Tue,  8 Dec 2026 22:05:49 +0100
Message-ID: <20261208210550.4155398-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=3410; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=4gQDpWxOurdm1G2J+znLkLmjPXIJBzipYN8PL+jKka0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHEu7n/PiiNf+xt3PE3K4mkKqncgVTpyVxyyj ny7pQH0LlOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxhxLgAKCRCPgPtYfRL+ TmRCCACBGbVF9E6aEiL8Y5/0b7608DkYPOn/LZmXoEYJSilyth/cgj+k+PPDdAjddcmln9mCYsR v/1MJ/8ZdqU7bXGPVeEUZrILSQN75KNI0AsquYZF7bKTo+jFKx9KZ1IBiEF6gJdaN0+lNvvjnpJ 55/tmSAWUTHJPSwRn2lbPP10rbvJPsxzA0xuKp9bWfmX9546ixUakme+xCXHx+34QlWqRvtsJMy cUfPHBgNwth6eGdxgPuX2tPBnbonKuuR2eRbaPHNFn8DH8WhmFOSHk6FN82SUIG18vvxzDsqQLy jL12LASznEYiIWzlKlcS+8BB3YU8ryo/eQhO+hO9A2wzIkmm
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin
modules") MODULE_DEVICE_TABLE uses the 2nd parameter unconditionally. So
a __maybe_unused marking of the respective arrays has no effect and can
be dropped. Drop these markings for four serial drivers.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
Hello,

there is another driver that has such a __maybe_unused, there is a patch
for that driver already on the list (see
https://lore.kernel.org/linux-serial/e9ebc84efca3b347bde38e6134669259edddfbbe.1795601260.git.u.kleine-koenig@baylibre.com).

In reply to that Hugo pointed out that there are a few other drivers
where this fix applies. I found another one, that Hugo missed, probably
because the array has a different type (struct acpi_device_id[] instead
of struct of_device_id[]); the situation for that is the same however.

Best regards
Uwe

 drivers/tty/serial/8250/8250_tegra.c | 2 +-
 drivers/tty/serial/clps711x.c        | 2 +-
 drivers/tty/serial/max310x.c         | 2 +-
 drivers/tty/serial/sh-sci.c          | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_tegra.c b/drivers/tty/serial/8250/8250_tegra.c
index 1e616b6d1a1a..6657375c19c2 100644
--- a/drivers/tty/serial/8250/8250_tegra.c
+++ b/drivers/tty/serial/8250/8250_tegra.c
@@ -170,7 +170,7 @@ static const struct of_device_id tegra_uart_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, tegra_uart_of_match);
 
-static const struct acpi_device_id tegra_uart_acpi_match[] __maybe_unused = {
+static const struct acpi_device_id tegra_uart_acpi_match[] = {
 	{ "NVDA0100", 0 },
 	{ },
 };
diff --git a/drivers/tty/serial/clps711x.c b/drivers/tty/serial/clps711x.c
index f0f19481ce1e..a3f3b304d736 100644
--- a/drivers/tty/serial/clps711x.c
+++ b/drivers/tty/serial/clps711x.c
@@ -517,7 +517,7 @@ static void uart_clps711x_remove(struct platform_device *pdev)
 	uart_remove_one_port(&clps711x_uart, &s->port);
 }
 
-static const struct of_device_id __maybe_unused clps711x_uart_dt_ids[] = {
+static const struct of_device_id clps711x_uart_dt_ids[] = {
 	{ .compatible = "cirrus,ep7209-uart", },
 	{ }
 };
diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index de8a1f05cf30..ef60d296f7f4 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -2109,7 +2109,7 @@ static void max310x_remove(struct device *dev)
 	clk_disable_unprepare(s->clk);
 }
 
-static const struct of_device_id __maybe_unused max310x_dt_ids[] = {
+static const struct of_device_id max310x_dt_ids[] = {
 	{ .compatible = "maxim,max3107",	.data = &max3107_devtype, },
 	{ .compatible = "maxim,max3108",	.data = &max3108_devtype, },
 	{ .compatible = "maxim,max3109",	.data = &max3109_devtype, },
diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index abaab62971b0..352aaaa43070 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3648,7 +3648,7 @@ static const struct sci_of_data of_sci_sci = {
 	.params = &sci_port_params[SCIx_SCI_REGTYPE],
 };
 
-static const struct of_device_id of_sci_match[] __maybe_unused = {
+static const struct of_device_id of_sci_match[] = {
 	/* SoC-specific types */
 	{
 		.compatible = "renesas,scif-r7s72100",

base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.0.rc1

