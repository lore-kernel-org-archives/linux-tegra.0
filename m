Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649035;
	b=jhv7JploHW4xAST8qe62jP6onOEOxl1VtmBO1WgwdWgk97ao7hQnLyFshB26DjGWpMBc
	 MbhiU55e+vTSyix7S/vz1/Jo6w1wxdxhpuD2byaRzEH27vyQnc6T8e/eWjkMYeqR52Xfv
	 TZOnPP+Ns6F33DnK1YNwUPiWplDYFqB1NqvIimm53ThPjVugx7CllJJJe6tzCYaQQAAHJ
	 Z0r1O2tAHqvXBL9njKmPCcd3XHzh4Bf0vMPwDiqbQpuTU1RQWyitYF+s3WpYyRDb0BMaX
	 8Rs8czAzxADeS8MZenp0z6+GNWR8G0HO6iaYrzDDG8A2oYFKWsqGtzWNkLhNJMw27QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=dTU6yUT2eJFgWMslGHGpipyg7Z6VvhDEym36jIvGeso=;
	b=wYACgL41Xcck4OtqKzTdeOa5qFQVSr+3xsE/jQpHA6FDVg+KtlPjohOQorSf4tFjZWdl
	 4YVCFVHT1GXTSvJZPXzh3qpheKorZW9VcQCzmH0mTwB6lB91cV4an+FKac8jM/uSVsiJu
	 yESKgsg7CI3OcDBIhx2NU8oUf28ZSSK5q0qsoazgKlTqlS5qns72MN1RUMOdZQAItmeKU
	 ajaQXTTUR0hU95ubjqTtn+FEk1URmo25aYpwxSBRNeiy52Cd3q62Bb+oOLLIa5feIfjBp
	 K0ztcAK3Urq6YoxHW/QRDaRJFnfocFU71GlEcvzQnmCEU+hc+Co7vAvrC6A/0QQtMQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bc8/4IzN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC810606A322;
	Mon,  7 Dec 2026 13:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bc8/4IzN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5D31F00A07;
	Mon,  7 Dec 2026 13:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649035;
	bh=dTU6yUT2eJFgWMslGHGpipyg7Z6VvhDEym36jIvGeso=;
	h=From:To:Cc:Subject:Date;
	b=bc8/4IzNJKTWZf5Dyc9+M7F6peb3L+6e7mWrp7xXpCISQdpR7eWfJOFF5HdvF7U2Z
	 zdsPeJ1Dc+bgDzZlWptBE5nlKWs+sgxuUR3QmG6nxE+ZUsHYrcM5KnHIfTdUGbwtdx
	 5eoPamiGBYcOYgn310JnBWpuY0uJRDsaxM8DG6lzYL97Klfo24JxN00WvawtqWznDU
	 Czstsoo70gxXZEIIRoiXSYkxZgLV314u5Ikv1wPyIwWMaAr3nBSojwFXeTVI9yI9Tw
	 3KdC6NfuMk2KTiI1OR6WtdCTgttBbScpx//DtUwfxS99fGvVbESX/2PlfVGEUuq30V
	 wzStS1I3AytgA==
From: Thierry Reding <thierry.reding@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [GIT PULL] clk: tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:10:31 +0100
Message-ID: <20261207131032.1406877-1-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
Content-Type: text/plain; charset="utf-8"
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

From: Thierry Reding <thierry.reding@gmail.com>

Hi Stephen, Brian, Jerome,

The following changes since commit e6c898ae950542b8be9ee0c549af3c3039d29d97:

  firmware: tegra: bpmp: Add per-SoC EMC clock ID (2026-11-27 15:21:58 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/for-7.5-clk

for you to fetch changes up to 975410b484406d25bfc34ff95c871cd0372a7f9e:

  clk: tegra: bpmp: Do not cache the EMC clock rate (2026-11-27 15:23:49 +0100)

Thanks,
Thierry

----------------------------------------------------------------
clk: tegra: Changes for v7.5-rc1

This contains a patch to make the EMC clock rate uncached. It depends on
changes in the BPMP driver which will be shared between the ARM SoC and
the clock trees.

----------------------------------------------------------------
Johnny Liu (1):
      clk: tegra: bpmp: Do not cache the EMC clock rate

Thierry Reding (1):
      Merge branch 'for-7.5/firmware' into for-7.5/clk

 drivers/clk/tegra/clk-bpmp.c | 3 +++
 1 file changed, 3 insertions(+)
