Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174345;
	b=bQ8mh1giddGC0E8NXB+RKpqQ6JyG/uHyAFPYi0BPrqLYN6UbveTzqXWmfP2Veol7/i2H
	 fvWmR1qoehrSNrrqpq/Kr9h+xEThs3YS7E/MlVwG2it8jCGkJZWOtIdl57TgViFFPXrTd
	 dSq+p03XMP/DyE0JDFuLnf9jKV1bAlyS6+yLGecZf/9iOvr5mqAk6fyJk2GzxIu7qqLgh
	 7Dy3CkaWWcLR93BuY8Cfzcn2OfHk/OZ/Qko8enJX4sMHEmwW2czJvXv047/PABpmXNxql
	 eELpTeeN22oz6rcNMpOjJF6ihurDvfDbwzsIr+Kjv6MOSqfx9Fj8dKY2sMNWZY68+dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8w2T8FS5OanuUaJdtH2LYFsWq2dfByAPEzCIVrvpxwk=;
	b=C0RANpQ43ygF6GNmeqHT6ucb/OZD10LhnzvEDPUxCY2q3LL+IXdamAGPVm3V6hVvkOzD
	 qkCOWnJ5TimfMLSFHI3/BYJZksB5t39AaK/QIF07j+uL6B95qux2KyqP09HghDvSqy3Cr
	 65HoLSCnMST2I6Obknq8DOXu2khuKmZPhHRkkT/v7lx7MgcUPbS3Lk1kK9TxJ4/p6+ZXd
	 H5lSOv9BRiwSCqeMyk1negsG2qcSSmFYYVA+Nl6fKpzJMoNfFgZu04SZLNQSXDIHhqDsj
	 5hK4ZfOq4sgQseQHekZD2gIg+zswSJeSfOYSEu4MSCAnpaMPl/InLV4rpIiBkPxt1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCjjSqyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBC2606A31A;
	Fri, 25 Dec 2026 04:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCjjSqyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8361F000DA;
	Fri, 25 Dec 2026 04:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798174344;
	bh=8w2T8FS5OanuUaJdtH2LYFsWq2dfByAPEzCIVrvpxwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SCjjSqyWtbQAjsNQ8IQEFwdTG70iYZOWzt/Sn7fi7ERaw3cxAD+fOFKR6Da8FOu3+
	 pkOKFrOZmG+Ahiv/FeZrINMsQ3rzPxri1Ful8xuff8Bw5yt4yKREMCs+hJDNbNNbTK
	 7q+UmOVhQgB3r3IP9sXxclbTzYGNO8DKfPkQLlk2QpwWkgOk40tLhk1KjCXNL86qch
	 0dvNpdPiKhQN1GvNqUawwRolMcMNVai1UC9GHTD9PU79OzmG49y0XwHKo1s15PplKI
	 S96EO7i50R0ZISouBzV+iu4Gq4Hlj0esnxVXiKolOJgqlVcZqvk2kYVcZGLwaw9fEF
	 a3GB1z/VmAROg==
Message-ID: <sashiko-outbox-287892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/16] drm/stm: lvds: set the panel orientation on
 the connector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
In-Reply-To: <20261225-drm-panel-orientation-v3-5-48775405e7c5@oss.qualcomm.com>
References: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
 <20261225-drm-panel-orientation-v3-5-48775405e7c5@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 04:52:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/stm: lvds: missing Fixes trailer for lvds_attach()
  orientation fix
--

commit 6adce2d08f0a71d1c23375acc447709828c2ec40
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> drm/stm: lvds: set the panel orientation on the connector
>
> The panel is used directly, without the panel bridge, so nothing sets
> its orientation on the connector apart from the workaround in the
> get_modes() of some panel drivers, which runs too late.
>
> The existing drm_connector_attach_encoder() error path leaves the
> connector on the list as well; that is a separate fix.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for missing panel orientation initialization in
lvds_attach().  Should this include:

  Fixes: aca1cbc1c986 ("drm/stm: lvds: add new STM32 LVDS Display Interface=
 Transmitter driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-drm-panel-=
orientation-v3-0-48775405e7c5@oss.qualcomm.com?part=3D5
