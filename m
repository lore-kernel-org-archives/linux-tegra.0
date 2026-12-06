Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599043;
	b=44sHLiI1n/iiQCih4F0vRciV/ZKVfn8ulJOtsTofB6rSNu6FnYoQGiVHzukkbjgNJ8jT
	 vNkLMtSvfs3KAYkNPZSyo9A87o4d2J5HiLQROF12SY25MFsfOxJybOwWi4Zio55jL+LLT
	 9jwF+QLTTs3UJnSYCVoxnNc+guI7ySV3O6PTKfqJBIkvKkyn4j174ZmMOd8cOY3oxHS+d
	 0aOSIU7Vd7YhTUmGWQjuyJJH8mdUTkXVWjPGVy7qHSTGaUqs/hP7/VN+HBzI2ZOb2Cx4o
	 CKiu3MzL32G/4bJ8/SGSNL660x05k0UAFfJEXatUtWHjr5YSXRuF9LntPZYt1/vBJZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599043;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AipVokrVZRi7v9HBJ1Zfgjszsa0CLvivcHlOeml4FhI=;
	b=aEDNvxMC70hYSDz5fQr/ioaw4leatpqSij/M4Z81Q3zbo+lQUqn7MV70LzESQGFx29Qc
	 A3WN0GTfQEXC+sj7BbHx7N/8Gz3wx846S1V6WhGNe39F/cKho7tbMTKpTFCAO4OAPRoHA
	 tilLbddds3aJcPzHnUVOzR+oIRGLYNlAlBShEwsULWiW+OkaH2a/xSvibY2uzxAYfTBC3
	 23gWA8X5yTFdglm078nLrPAgGAzmazd61Dw3TwR0HrTl2X19/lBgqhYhCdZy1bAleEcJN
	 BNdaFbj3t3CHpk3eEO4I9WxjhlXkh1XPa/zag8BnSx9GGcWfvARm+f1RmO5x9YfFwoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H17KjV56;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66CF606A322;
	Sun,  6 Dec 2026 23:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H17KjV56
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796599043;
	b=rLrWA2K1oXk7CYssByQaKwsbAMXhtLo7vsoTwAgN0x7G1PcSYGWo/0ORpBS7aNsjS2ME
	 HqzLgdPqnJfGgdXOQ2Ko6c4ncQ1aTZUwts6gGdGQBCl4L9NV56Fzp+AoATZH3XIicQXuT
	 hwY7ewptbCPtC6g+3qC1o+QVCKd+IvF2LAlB6OAXHyH487LYFsgitsWVL0hlqX9ifOPFo
	 NQfrJpThpbMu1i8eIJExEE7eiKLweGUXlPrUT2BZ8zIJbkGv2QCJ3TpagpM4bPq9MRug6
	 Mflg70mujQ1H8ZYM9AYjqKJ0PXQDuJMD7YaBG3jEXUyxjbF/ZcZwU1SXHfPuC1cJxvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796599043;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AipVokrVZRi7v9HBJ1Zfgjszsa0CLvivcHlOeml4FhI=;
	b=0/KaJbA0HhAXh7GvHWnLQfpD4LZLhM+MurTNEWWuhRfT6mn7d4zz93weoimHASWcXx9B
	 uh3qKIdyb1pBvsYHjOxIZ11NVtpOUnIUjYyzjbwfLx96Fzo9s1bvAxSaoCn8nLmGNRU5i
	 LtdoobNqMP/nT7Pg2wwX3ZrapLI06a4YTB+3SKWLrhXGBw9hhSVbIGuStjZnWA+Ubp/HQ
	 8LvTDSmi0iKp+rjQJcUq6ZYpeDkZOtp/cUOprP9umtgAaH1Wt3V9QxsBeo0li02fYKs2d
	 1r4HLSc9a1VtCD30hANokha9Qcxpk/Iy90WrGj6KJVA4Pnj7rZVzwibeZio5oohvmyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 788E91F00A10;
	Sun,  6 Dec 2026 23:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599043;
	bh=AipVokrVZRi7v9HBJ1Zfgjszsa0CLvivcHlOeml4FhI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=H17KjV56I0NvCHlW5thKl1MNWBRnZQZO1LmaoRSAOotNPMTTPpYOIBBdJ9BM0DSZ5
	 9PD/NgHz0ueAVS5+G0iHS4aL3f/IToYXLaqoUC8a629wBry4LFMWlvuSESXQ92/MUF
	 RKHhT8lWghAwV5VoiCTdSQbmD58T781xQNNnnxicpdm+DlfgbJ3Q/sAzWOVwvRbM2r
	 W0RHBdw4BIwOc8L8l64iVsiE5pAVebZbhvZJNG7pdsBPk3SnzC2Wigj3np827jj/Xd
	 WJFxMGN4XnXX34TakUpuLkaRjVLPeTmmxpYU5go+wr4GcKNknQ6ZGSXvEVRTVJIvS7
	 eL1STJHa58vMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CBD8E50996;
	Sun,  6 Dec 2026 23:17:21 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Date: Mon, 07 Dec 2026 00:17:18 +0100
Subject: [PATCH] ASoC: tegra: Don't report jack events to a freed jack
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
Message-Id: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm3CjGZAr2Jc1KFAMQJpB0JCu
 LujLt/i/x2MVdjgVuygvIrJNGa4UwGxp7FjlCYbfOmDc97jMltSpjcm7pSQbIo4UHxhc3aXOpR
 VaKsr5HxWbmX7re+Pv215DhzT9wfH8QGmd2oPfAAAAA==
X-Change-ID: 20261122-upstream-tegra-asoc-jack-d31486076f79
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Ion Agorria <ion@agorria.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, Sheetal <sheetal@nvidia.com>, 
 linux-sound@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796599041; l=8111;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=RwEzDUwvWb8DMC5xeGkmHTMvfMbSZnX1RZB38RMT9k4=;
 b=wZXLXUyOCjobFnIHStELSQQLrS+f7Omisg7YxUFLOLx5rb5TTtyANFyIwZ8NCvw+Go/npT6r7
 zsThygZRcQPAdNGL24/WG8UbbKNRUOsaPE+1DlA2Na0ifvCE701ISih
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de
Content-Transfer-Encoding: 7bit

From: Patrick Fischer <admin@tsv-stahl-riesa.de>

Unbinding the codec driver while the Tegra sound card is registered
frees the card and its struct snd_jack, but the jack detection GPIOs
keep reporting to it: snd_soc_jack_add_gpios() ties the GPIO, its IRQ
and its delayed work to the platform device of the machine driver,
which stays bound. On a Tegra Note 7 (Tegra114, RT5639) with a v7.3
based kernel and slub_debug=FZP, unbinding the codec and then toggling
the detection GPIO gives

  Unable to handle kernel paging request at virtual address 6b6b6b7b
  Workqueue: events_power_efficient gpio_work
  PC is at snd_jack_report+0x3c/0x174
  LR is at snd_soc_jack_report+0xfc/0x23c

The driver also adds the GPIOs from the DAI link init callback, i.e. on
every bind of the card. A later bind adds the same GPIO a second time,
which requests the shared IRQ again and reinitialises a work item that
may still be pending.

Request the detection GPIOs only on the first bind, point them at the
new jack on later binds, and stop reporting to the jack from the DAI
link exit callback, which runs before the card is freed. The core runs
the exit callback only for a link whose init callback succeeded, so
call it from the error path of the init callback as well: a GPIO may
already point at a jack that is freed when the bind fails.

The use-after-free was found with the help of an LLM coding assistant
(Claude Code), which traced the oops to the freed jack.

Fixes: cc8f70f56039 ("ASoC: tegra: Unify ASoC machine drivers")
Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
---
Tested with slub_debug=FZP on two boards; the patched kernels had the
same code as this patch.

Tegra Note 7 (Tegra114, RT5639): unbind the codec, then toggle the
detection GPIO. A v7.3 based kernel without the patch gives the oops
above. A v7.4-rc3 based kernel with it gives no oops and no SLUB
report, and the jack reports again after the codec is bound again. The
detection GPIO of this board revision does not toggle, so
nvidia,hp-det-gpios pointed at the volume-down key for the test.

Nexus 7 2012 (Tegra30, RT5640), v7.4-rc5: unbind the codec, then suspend
and resume. The PM notifier of snd_soc_jack_add_gpios() queues the
detection work after resume. Without the patch that gives the same oops
in snd_jack_report(), with it there is none, and the card comes back
after the codec is bound again.

The headset and microphone jacks were not tested.

simple-card and audio-graph-card now free the jack GPIOs when the card
is removed (b59a20808727, 698fdd31522c). That does not work here: the
driver gets the descriptors with devm_gpiod_get_optional() in probe, and
with "nvidia,coupled-mic-hp-det" two jacks share one descriptor, so it
would put descriptors that the driver still holds. Getting them on every
card bind would be the cleaner rework; I can do that if you prefer it.

Svyatoslav's "ASoC: tegra: Consolidate and update tegra_asoc_machine"
series changes the same function and would have to be rebased on top of
this fix.

Tool use: Claude Code also wrote the fix, the test scripts and the
texts. I reviewed the change; the tests ran on my devices.
---
 sound/soc/tegra/tegra_asoc_machine.c | 75 +++++++++++++++++++++++++++++++-----
 1 file changed, 66 insertions(+), 9 deletions(-)

diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra_asoc_machine.c
index c4e62e2b7fd0..f72ed1321c74 100644
--- a/sound/soc/tegra/tegra_asoc_machine.c
+++ b/sound/soc/tegra/tegra_asoc_machine.c
@@ -10,6 +10,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/workqueue.h>
 
 #include <sound/core.h>
 #include <sound/jack.h>
@@ -138,6 +139,54 @@ static const struct snd_kcontrol_new tegra_machine_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Mic Jack"),
 };
 
+/*
+ * snd_soc_jack_add_gpios() ties the detection GPIO, its IRQ and its work to
+ * the platform device, while the jack it reports to is freed together with
+ * the sound card. The card can be unbound and bound again while the platform
+ * device stays bound, for example when the codec driver is unbound. Request
+ * the GPIOs only on the first bind and point them at the new jack on later
+ * binds.
+ */
+static int tegra_machine_jack_add_gpio(struct snd_soc_jack *jack,
+				       struct snd_soc_jack_gpio *gpio)
+{
+	int err;
+
+	if (gpio->jack) {
+		/* Report the current state to the new jack */
+		schedule_delayed_work(&gpio->work,
+				      msecs_to_jiffies(gpio->debounce_time));
+		return 0;
+	}
+
+	err = snd_soc_jack_add_gpios(jack, 1, gpio);
+	if (err)
+		gpio->jack = NULL;
+
+	return err;
+}
+
+/* Stop reporting to a jack that is going to be freed with the card */
+static void tegra_machine_jack_detach_gpio(struct snd_soc_jack *jack,
+					   struct snd_soc_jack_gpio *gpio)
+{
+	if (!gpio->jack)
+		return;
+
+	WRITE_ONCE(jack->jack, NULL);
+	cancel_delayed_work_sync(&gpio->work);
+}
+
+static void tegra_asoc_machine_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	tegra_machine_jack_detach_gpio(&tegra_machine_hp_jack,
+				       &tegra_machine_hp_jack_gpio);
+	tegra_machine_jack_detach_gpio(&tegra_machine_headset_jack,
+				       &tegra_machine_headset_jack_gpio);
+	tegra_machine_jack_detach_gpio(&tegra_machine_mic_jack,
+				       &tegra_machine_mic_jack_gpio);
+}
+
 int tegra_asoc_machine_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
@@ -159,13 +208,13 @@ int tegra_asoc_machine_init(struct snd_soc_pcm_runtime *rtd)
 		if (err) {
 			dev_err(rtd->dev,
 				"Headphones Jack creation failed: %d\n", err);
-			return err;
+			goto err_exit;
 		}
 
 		tegra_machine_hp_jack_gpio.desc = machine->gpiod_hp_det;
 
-		err = snd_soc_jack_add_gpios(&tegra_machine_hp_jack, 1,
-					     &tegra_machine_hp_jack_gpio);
+		err = tegra_machine_jack_add_gpio(&tegra_machine_hp_jack,
+						  &tegra_machine_hp_jack_gpio);
 		if (err)
 			dev_err(rtd->dev, "HP GPIOs not added: %d\n", err);
 	}
@@ -179,13 +228,13 @@ int tegra_asoc_machine_init(struct snd_soc_pcm_runtime *rtd)
 		if (err) {
 			dev_err(rtd->dev,
 				"Headset Jack creation failed: %d\n", err);
-			return err;
+			goto err_exit;
 		}
 
 		tegra_machine_headset_jack_gpio.desc = machine->gpiod_hp_det;
 
-		err = snd_soc_jack_add_gpios(&tegra_machine_headset_jack, 1,
-					     &tegra_machine_headset_jack_gpio);
+		err = tegra_machine_jack_add_gpio(&tegra_machine_headset_jack,
+						  &tegra_machine_headset_jack_gpio);
 		if (err)
 			dev_err(rtd->dev, "Headset GPIOs not added: %d\n", err);
 	}
@@ -198,7 +247,7 @@ int tegra_asoc_machine_init(struct snd_soc_pcm_runtime *rtd)
 						 ARRAY_SIZE(tegra_machine_mic_jack_pins));
 		if (err) {
 			dev_err(rtd->dev, "Mic Jack creation failed: %d\n", err);
-			return err;
+			goto err_exit;
 		}
 
 		tegra_machine_mic_jack_gpio.data = machine;
@@ -210,13 +259,19 @@ int tegra_asoc_machine_init(struct snd_soc_pcm_runtime *rtd)
 			tegra_machine_mic_jack_gpio.jack_status_check = coupled_mic_hp_check;
 		}
 
-		err = snd_soc_jack_add_gpios(&tegra_machine_mic_jack, 1,
-					     &tegra_machine_mic_jack_gpio);
+		err = tegra_machine_jack_add_gpio(&tegra_machine_mic_jack,
+						  &tegra_machine_mic_jack_gpio);
 		if (err)
 			dev_err(rtd->dev, "Mic GPIOs not added: %d\n", err);
 	}
 
 	return 0;
+
+err_exit:
+	/* The exit callback only runs for a link that was initialised */
+	tegra_asoc_machine_exit(rtd);
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(tegra_asoc_machine_init);
 
@@ -552,6 +607,8 @@ int tegra_asoc_machine_probe(struct platform_device *pdev)
 	if (asoc->add_common_snd_ops)
 		card->dai_link->ops = &tegra_machine_snd_ops;
 
+	card->dai_link->exit = tegra_asoc_machine_exit;
+
 	err = snd_soc_of_parse_aux_devs(card, "nvidia,aux-devs");
 	if (err)
 		return err;

---
base-commit: f8c9e089ed5c8daf78ca92ff0229ea696a29bcbd
change-id: 20261122-upstream-tegra-asoc-jack-d31486076f79

Best regards,
--  
Patrick Fischer <admin@tsv-stahl-riesa.de>


