Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975671;
	b=qN1H558+vwEeYiZR1dxzb6cxL5+MJQW0HM7KrEx1H5qYjcP7rNifXJ+JnO7r+QY8HgE0
	 C7UoJBfU6X2wFh9j/6VvdeBIsoQ8HFOwIx8voMi7Hu9k8FuSX+mZmHiK3w0U6SOoHIxal
	 KlrL0vunefD2RifSfbfM0ZaiR3KE2aJueevxkYjUbV/lsgP2zksnjaPyPORn85embY1qg
	 P7F2bFeViVQhhWoQk2eLcvcxoFAVWUNbd/NyqOXCKKwjZohgsoROZN8KTQpKfM0pFYdkl
	 /8v+JcnWQ7qbvMxpDvui/U2uC+hUX1XjiqkoCItX6ikpXeYPfEWCjmOfbSS0soqE9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=VZOF4ptIWpomknGbArw+L99HatHvPD12jdydHfl26ywveIdOhOzESx4P3J0/2qkbtj55
	 /58+0n8yFNeqR0n4TW0ML7Ok2qXfkjtbj59f6FEJQf2hzE4z66qJSUMAVja8GI+x8i47H
	 Dw5SkKJNfBOenE6Qpt4jTM3Qf+vFFaEgMCNVXS0HH5pd7HgtlciASTALQrsxP67cQNUW2
	 XIHjW3MIMhlmK5s5pSt3KKQYEBrhEqX/HAsf8mimXdYyqIfRMRRalnFQATFbeKeadiFL5
	 fHTVdV6bCPPv2PYsMzzNrufHqgSThEV37uthjGjCrgK8HxrEs0f2aPLixV3m4ylTr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnnVyFg;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAE8606A32C
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAE8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnnVyFg
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso18182557a12.0
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975670; x=1796580470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=vZnnVyFgptpu+Q4QIlYLWMU3I5IbjjRXzJoPCTwvBXnNhjvcg8i/eoe2qvTWsH41px
         is6Ec43tcVE2XbeXeeXC6caHxZSMvOOOm0zNn13UOSrj9s8eSAHYtypYhum9NLMqa6Ij
         1BhOhO9rl94ZhI87/wCxPmswR2o69Ek5YhppA6QzyVDJOgdVegn32ux4SopXEOgMaQmP
         5vrBA/ZyfwNkoXQwPQsfLy7KaD9pki6Tkhayly2sFkN+r02FJc4cON5gVhtAj7eIEzb0
         klNylFaxYHhed4mmBIlYJv1lTrbytC4P/zHfV42kW20BiNMNn071gd4YxbXD1J0MGQjQ
         m/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975670; x=1796580470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=FiGE64MInU9Y+ik7MY36efw+610NaNqWHa2JbRXo48M0X9s08hoBevndjsRqYcoVgd
         eQD3IkbU3tJMBlAeRAiZQmoMU7M4HDwbKFHlvbUmzjpt+Vd/ul3aTRbXzaoTKyLtjWNc
         LaXF3ChnAMVat1/4BMzD/c/IMswKZBPDJdbR+xajaU/WZboIJJ7KgZeY3CdSVO81EHLI
         bSC2b0L7gY+x5BY6jSKILoPcJqu76925Z8/MAUCcpU7zsQHiGtBmecoYK8KX4LV4lALm
         yU1VBewVVENx3TPf9nyYSCIQpZeMgm8pdXH9IfFVatm02ESyrn9C1qFqrdfUyAY7TW3d
         adRg==
X-Forwarded-Encrypted: i=1; AL+hErEHJkixg0hAotkyL+dd2a/I0T90wqD15FMUP9pkvNRlG3a48nlYnKuuzUXvtW/vDDmKizVLyT6EJRh9uA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oy5BT31uaJuiQIdH3gfFWGSGjykGZkY7ps90D8S01yayirUiY
	0RbqacYjofDT/N2HovAugNayknKLDVT9YrLSLAgsy7y6X1HymLFI4zCT
X-Gm-Gg: AZFdTZeU9ClGIsd10MVgCJIG9GC4jGB/+26DXNoEVAMqkU6slL/UOPgLxF5iQORKdsO
	Wux05jItx3uH/1fo6zF1lvayNuubH42nJGrA2o1YLZG7vI88OLTHGzTgaPw8toUkmyvfKDyRWqb
	DePm61RWKtRDTol+WyO5pgrX+EgdRPR8OE/o6DlJAU3CFdnVEVt45dZfYRBsOEv/VQgbNMPTpAY
	N45xWWJ7e64200YuGYFlEOdVhsGwz+pwO8uOR2JwBJ1G1u9+NgSYbZB+mdZR8b974vyrCD9amRx
	vsSAECJewy7QSEQ5hRHvOCMBw3Sa7dKfUtgoHDUb5C8R1RAl66QQN+B0bhCaQbE6UP02XBwaU6X
	q2NqtpRXB3DIb7PN5Hsof18rk+lw8guiSo/QedgC3ZyqM3Khf+HLolxi5kXV9lbF6wy03eymW5m
	iSzEdbnOWg0M3btAc/yZS07P69iZvRoJVD2JoVTKd3g9TpelIDYnohu4F6wfNvLojb7YNmVsADG
	OYhCmCRSZFsv9H/bD/ryNm01kmJG/QgCAFTzxmu/Ogm1tr8ja7fKpjW2u3LdGm2PjYWajfTkbjr
	Am/Yz6eSTSSCh+UJZc8wPmalGz/4RoSeOSMkWlK0E5H/iLHX/PGOYFalaFm4K9jGLNLIedxZI7g
	Mr+Y7SBppH00=
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id a640c23a62f3a-c519d9cc960mr1356112266b.13.1795975669734;
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 06/15] media: tegra-video: Expose SoC stepwise frame size limits
Date: Sun, 29 Nov 2026 20:07:13 +0200
Message-ID: <20261129180722.142186-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Add a const struct v4l2_frmsize_stepwise *framesize field to
struct tegra_vi_soc to define Tegra20 and Tegra210 frame size limits. This
will be needed for CSI/VIP and VI frame-related operations.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/tegra20.c  | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/tegra210.c | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/vi.h       |  2 ++
 3 files changed, 22 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
index cdadff98eae75..e2f808a0e51b2 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra20.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra20.c
@@ -809,6 +809,15 @@ static const struct tegra_vi_ops tegra20_vi_ops = {
 	.vi_stop_streaming = tegra20_vi_stop_streaming,
 };
 
+static const struct v4l2_frmsize_stepwise tegra20_video_framesize = {
+	.min_width = TEGRA20_MIN_WIDTH,
+	.max_width = TEGRA20_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA20_MIN_HEIGHT,
+	.max_height = TEGRA20_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 #define TEGRA20_VIDEO_FMT(DATA_TYPE, BIT_WIDTH, MBUS_CODE, BPP, FOURCC)	\
 {									\
 	.img_dt		= TEGRA_IMAGE_DT_##DATA_TYPE,			\
@@ -850,6 +859,7 @@ const struct tegra_vi_soc tegra20_vi_soc = {
 	.nformats = ARRAY_SIZE(tegra20_video_formats),
 	.default_video_format = &tegra20_video_formats[0],
 	.ops = &tegra20_vi_ops,
+	.framesize = &tegra20_video_framesize,
 	.hw_revision = 1,
 	.vi_max_channels = 2, /* TEGRA_VI_OUT_1 and TEGRA_VI_OUT_2 */
 	.vi_max_clk_hz = 450000000,
diff --git a/drivers/media/platform/nvidia/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
index 82d054c9c34c5..6501229bb74bc 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra210.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra210.c
@@ -705,6 +705,15 @@ static void tegra210_vi_stop_streaming(struct vb2_queue *vq)
 	video_device_pipeline_stop(&chan->video);
 }
 
+static const struct v4l2_frmsize_stepwise tegra210_video_framesize = {
+	.min_width = TEGRA210_MIN_WIDTH,
+	.max_width = TEGRA210_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA210_MIN_HEIGHT,
+	.max_height = TEGRA210_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 /*
  * Tegra210 VI Pixel memory format enum.
  * These format enum value gets programmed into corresponding Tegra VI
@@ -815,6 +824,7 @@ const struct tegra_vi_soc tegra210_vi_soc = {
 	.video_formats = tegra210_video_formats,
 	.nformats = ARRAY_SIZE(tegra210_video_formats),
 	.ops = &tegra210_vi_ops,
+	.framesize = &tegra210_video_framesize,
 	.hw_revision = 3,
 	.vi_max_channels = 6,
 #if IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG)
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 46328e488aa38..8788a88b9528f 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -71,6 +71,7 @@ struct tegra_vi_ops {
  * @nformats: total video formats
  * @default_video_format: default video format (pointer to a @video_formats item)
  * @ops: vi operations
+ * @framesize: frame size limitations
  * @hw_revision: VI hw_revision
  * @vi_max_channels: supported max streaming channels
  * @vi_max_clk_hz: VI clock max frequency
@@ -81,6 +82,7 @@ struct tegra_vi_soc {
 	const unsigned int nformats;
 	const struct tegra_video_format *default_video_format;
 	const struct tegra_vi_ops *ops;
+	const struct v4l2_frmsize_stepwise *framesize;
 	u32 hw_revision;
 	unsigned int vi_max_channels;
 	unsigned int vi_max_clk_hz;
-- 
2.53.0

