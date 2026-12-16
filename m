Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429824;
	b=MRh/iLPsZdHRXMS8Tt0C6D3roszsx++gZAJDkK2FJsmnUp43ORJVn658126g5g7fUgGZ
	 xGsWD52VNDVBmM4lVgTW0L/5ywSVvTwnlmH0UllaawRqOMiQL9oUWRj7dw0DsJCje/96l
	 /WfLy/aSY/Qrx8lrlSY01mzacTRShyRJUWlXqHJv1SntRlBoObtDl73/IbkycGOJP/7f3
	 ipldiwXT1JH5L8/rDpwbRgkDoMHigPvKeWVRhY/hNn7VY06vkooFmXmKc8ztSWzc6ajD+
	 RaEdfjYaFiOEwb3reYhUXm7O4npUYNDSPDLD6bcsCLfPkbNdJavtcIrd74u7Siilk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429824;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UVl1XszX2nf+KiYkxF3FR/4my5Kjc1xZHyMgrM73bZw=;
	b=1ibmS3u0gYuCpKopOjn+2ltJnARPo3LkLgqxbKYBMRSEKh5asE+fmD9plEpo8SxbKsKv
	 TQKnEq/uYGdVoVnT2B6iepFnk7I96Aq2X0V287nJ3NpdWlPLcxJbRWnDXCBGNfaEzHev+
	 yIsrXEcF+g2yVGW9EOK+m6Y4limzNju1crV0dtQ9vaCPCkFJ6a+CT0GNvMGZY6ZNT3dRN
	 q8vGVUC/RBP2DHihnPq5cxD15Uik4G2vnMYJms/Dc+GmpiZSEej9yN4n57QLWKelURPuX
	 JEhViooeJkg4mUAeNd23PbrEsjAL08GS8caP4UXy1ktcdTgihShy1MG8FfikQ0Zk55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="euW1D/f9";
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A38606A69D
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 14:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A38606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=euW1D/f9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429811; x=1797689011;
	bh=UVl1XszX2nf+KiYkxF3FR/4my5Kjc1xZHyMgrM73bZw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=euW1D/f9mB9icMQD1RnZDcvB6JMrWtfFbk/rSfbHMFgFp+1D74hcLsrJtBtJQ32VV
	 TsRQUCcA7M/MpvJgrjHucuPWtXjUNwg+n0WCByle6wZybUd6Vd53364JJ6GbOuvNjc
	 3b25Swo27YrYbed1mTDCbVVGrt4afUTXBN57v+AcKkaYtrvpDzsletY4LVN1kNcpb3
	 hLzbGrk77KKcufwNTL455x2LVYQVGqlM8d4D6hu0t4zfTT4KkpgZKRSjdjJSPHFLEs
	 gx5lW5KNZUtsIg9IEzlhjvkEQAwxwvG3EySuyv3P/rMK/fB6U4ecSfM9AmK2yV6gTt
	 s6sGYWtrea55g==
Date: Wed, 16 Dec 2026 14:03:25 +0000
To: Jaroslav Kysela <perex@perex.cz>
From: Minwoo Choi <binast.c@proton.me>
Cc: Takashi Iwai <tiwai@suse.com>, Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>, Dmitry Osipenko <digetx@gmail.com>
Subject: [PATCH] ALSA: hda/tegra: Disable clocks when reset deassertion fails
Message-ID: <V7R_Z9xtc0-D6w4Wq6qi_UnNev_l9tRD8C0QiDmFDOvVD4CSL9laqDXf8jseUrhMquHI-dkcR8BVbh8LPz6vruoeaVEdIXYgkxiuEuxL1rg=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 58bc9463cd5e658cd23fb8e945391a926cc3e79e
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Tegra HDA runtime resume enables the bulk clocks before deasserting reset.
If reset deassertion fails, resume returns with the clocks still enabled.

Disable the bulk clocks on that error path before returning the original
error. A QEMU KUnit test injects reset failure and checks the clock count.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 87f0e46e7559 ("ALSA: hda/tegra: Reset hardware")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/hda/controllers/tegra.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/hda/controllers/tegra.c b/sound/hda/controllers/tegra.c
index a765307c08f958058ae2e3178fe92a5a419e583f..78cad9f814503cfaae17e83574f=
b440355cf8368 100644
--- a/sound/hda/controllers/tegra.c
+++ b/sound/hda/controllers/tegra.c
@@ -202,8 +202,10 @@ static int hda_tegra_runtime_resume(struct device *dev=
)
 =09=09usleep_range(10, 100);
=20
 =09=09rc =3D reset_control_bulk_deassert(hda->nresets, hda->resets);
-=09=09if (rc)
+=09=09if (rc) {
+=09=09=09clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
 =09=09=09return rc;
+=09=09}
 =09}
=20
 =09return 0;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


