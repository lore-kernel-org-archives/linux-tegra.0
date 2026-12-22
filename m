Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913165;
	b=qDukTJavD0d3mk8ypgmmmaYXOGUP0Roa5TcEF/CmaTSlSZFCHULXR4i1G0a4+lA2zbLJ
	 Ifv+5Pn4fyhoF5ou4Bq+Oek6GMjkypPIJfYH0HTCK1PLdiPSRzX2dd2Hsl/PeIV/hZ4l3
	 zJpvTo3S5owgBeg+/FICXDhAfLE/HZP5bicJVedsOge4RUYwouzpZ0OhAx9+PHDY6Hk25
	 0nxYJyfKkutO8bTcqGRkfrZZSu7Y/hTuF6uoCQ6MfYXpVPnOdZurZFTl6sTHfWGINBtym
	 EQNEOaXS9e/PnZYXhw5FriIv73SBTG/A6MLMEKF9p3jdZtlZTO/tQlfE4idxxJwe3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k8BuYzrAfE2lSkGIu4EVMEKBnuoUZGzRxoARNKzF3uA=;
	b=JNpiOGVMgeefOX4ODC1R69KNR48qPXM26ae9dWfQTYEoljnFrgPm8qtpBwsRf+2vW2/B
	 qFe/4qk2PNrx8jdaGT1lSaoDqPvWxJIaTDBGqBgog+M1ey4A2U3ETBmEgjNzEVjqJGkgS
	 NC9q2AQoPplk1dku/zhE9ZPMutpJQK8KzIOL6rtF9CZQUyb6tjJ9WgWiH2xnccIIfBEbr
	 iALURZATSLFrQO3FK88Jd4BQgAeGKvOFr3FaWgBEiQIAZs4xqKgMPdT4u2aVcYdgnWOn1
	 mPjWt6uXYWbnlB+zuko+te7CG3uWwahfFValmVhSZstHbWpfKbrOtBw/GSPup/KJM7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgJZKeWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC0D606A69D
	for <linux-tegra@vger.kernel.org>; Tue, 22 Dec 2026 04:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgJZKeWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0D61F000D9;
	Tue, 22 Dec 2026 04:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913164;
	bh=k8BuYzrAfE2lSkGIu4EVMEKBnuoUZGzRxoARNKzF3uA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GgJZKeWjZ08l13T8myp9GRUXq0uwymK/HVaEe04gYKKJQoI7lvi7dmUFSdDdQSX63
	 DwCESbQBrg40APEwAXe5K5yQ2KDHzFC8xBXywGRmC4RlSc5HeySW8bItbNIucBt8w9
	 wtXRnI0LauNPaJoatBK04DT19voVOfm15+XqMj6ZnCmn5P5GMGMdbn9GTToFhfEGia
	 KTHDzz50efx6gWNKCB8X/i5YNgaKgsy185aDMkkJAMutBcQv16dlSZ0haHjN00WEKS
	 KTekGm8ZYQSRbeQXtf36IC9TcnMp+w/m9z87jicgCchOrVVutIwn6F60tWrPXWJogq
	 Md78ZEfdVhLrw==
Message-ID: <sashiko-outbox-283756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] spi: tegra114: use runtime PM autosuspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Dobrowney" <tristan.dobrowney@ptxag.com>
Cc: linux-tegra@vger.kernel.org
In-Reply-To: <20261220-spi-tegra114-autosuspend-v1-1-b8e09620d3e3@ptxag.com>
References: <20261220-spi-tegra114-autosuspend-v1-1-b8e09620d3e3@ptxag.com>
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
Date: Tue, 22 Dec 2026 04:19:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] spi: tegra114: missing pm_runtime_force_suspend() on system
  suspend
--

commit 5061bbee6c80eae4c3ca9edb54f83424cac715ac
Author: Tristan Dobrowney <tristan.dobrowney@ptxag.com>

spi: tegra114: use runtime PM autosuspend

This commit enables runtime PM autosuspend with a 500 ms delay in
tegra_spi_probe() and switches the driver's runtime PM put calls to
pm_runtime_put_autosuspend().

> diff --git a/drivers/spi/spi-tegra114.c b/drivers/spi/spi-tegra114.c
> index d2a4ad8751d65..1936e4c243aa9 100644
> --- a/drivers/spi/spi-tegra114.c
> +++ b/drivers/spi/spi-tegra114.c

[ ... ]

> @@ -1438,6 +1439,12 @@ static int tegra_spi_probe(struct platform_device =
*pdev)
> =20
>  	init_completion(&tspi->xfer_completion);
> =20
> +	/*
> +	 * Don't gate the clock between back-to-back messages; suspend
> +	 * only once the bus has been idle for a while.
> +	 */
> +	pm_runtime_set_autosuspend_delay(&pdev->dev, TEGRA_SPI_AUTOSUSPEND_DELA=
Y_MS);
> +	pm_runtime_use_autosuspend(&pdev->dev);
>  	pm_runtime_enable(&pdev->dev);
>  	if (!pm_runtime_enabled(&pdev->dev)) {
>  		ret =3D tegra_spi_runtime_resume(&pdev->dev);

[Severity: Medium]
Can enabling autosuspend here leave tspi->clk enabled across system sleep
and skip re-enabling it on resume?

If system suspend starts within the 500 ms autosuspend window,
device_prepare() calls pm_runtime_get_noresume() and blocks the pending
autosuspend timer. tegra_spi_suspend() only calls spi_controller_suspend(),
so device_suspend_late() disables runtime PM with the device still active.

Because tegra_spi_runtime_suspend() never runs, tspi->clk stays enabled
across sleep (skipping CMD_CLK_DISABLE to BPMP on Tegra234). On resume,
pm_runtime_resume_and_get() sees the device as active and skips
tegra_spi_runtime_resume() before writing SPI_COMMAND1 and SPI_COMMAND2.

If deep sleep gated the peripheral clock, those register writes can fault
or hang. Calling pm_runtime_force_suspend() after spi_controller_suspend()
in tegra_spi_suspend(), paired with pm_runtime_force_resume() in
tegra_spi_resume(), would handle this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-spi-tegra1=
14-autosuspend-v1-1-b8e09620d3e3@ptxag.com?part=3D1
