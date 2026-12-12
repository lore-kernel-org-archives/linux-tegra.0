Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078813;
	b=xPiqA8j3l0U5B2L5ADqf7fBeMSzBO+AHKRLfZ0DYpjlR+MIRfa+w0hzlgKLj62Fj6Qn8
	 UgiKdXvlCZG0flBYDclNQJ1TXaymC8eKiZf8QeQ7AY6XmThoZmvEpdad++KD2rw8LW/da
	 IThiQvPTnPXNcnAJ5mXYEZub3/oS5ELo6cbNk8WOy8mvz8wkydhJmjbwIvEakLZbBMAy1
	 rBR7Jrei/VTmLKzpXjjvJP1DeWu68m2sOWi6KYqI9NiQIXXgnDGl4dUHFCgMU14+2VV9Q
	 2F3jx3ipE/l0AbxcllLEuFXxp0PeAqDbqPPWdHihtmGuT8gX8q1xOZwARgrqujcyYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
	b=t+t89MA41R3Wu8qJ1htsOfDLeFRR9AWm82lYTwxa2WtvmblM8jU0+za5vXR8BegvSdxx
	 1zO1DYs+l2Vq3sbVRmLMj3g2u4wiSZj8blVwlwy9O5O8O7fffw02QQ273Jdc43ucaq/KC
	 1Y3//Qo7xYWc5vR1hM0m+9hG1hCtYKnk3hE7IuOF2EJEXQa144idb2xTWRmPSAh18rizj
	 Nf/vNuDBCgXDKydU67OBJowhfYVjm9xwfwjl/bzACIWCvRdxA3ZIIb6sQmEdaQB5SrXLy
	 2jlmyQ9OiKE7jI6j0X6VQMLodbVybNJpiz85z5i1I5nSM2LsJCSO+KbFS3GfQh3pauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQel8YW;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038E0606A32C
	for <linux-tegra@vger.kernel.org>; Sat, 12 Dec 2026 12:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 038E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQel8YW
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so795252a91.1
        for <linux-tegra@vger.kernel.org>; Sat, 12 Dec 2026 04:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078812; x=1797683612; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
        b=DZQel8YWgrOmpFJqzgRPip++a4faw172sC+05aE/z5RRHvdhXZUUFOzSDEkauFi5Wd
         pZ1LHQ1wEj1C3PV1xr8qo8LjZzD6k1vRcPv+qek5hETLzib+JN0SI3aAp0lFBEq0X1b6
         X+mq93zOd8hp6pBvXiHOi9JLvxZka7z5CXJtElzU7sQwCbfsiNFks7/akgsJ9OTJ3uQD
         ioe+JXyfZHTrdv+lrtErLXRwMbw8lnNt7WATq6Y9VLUB3DRIVQ6GhmREU4Djlp5t6sGW
         gKwkjyQp2TgQyKoLTnn+Mfatiq6pJPVOjpf5/6jWlTNYvKVJcIxHR8zSVurshCgEXpNM
         goAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078812; x=1797683612;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
        b=n6YvZi2MAnSUw6EdTdHDIbEetH1ZtcVrP28z3Gc1JnxJTP7xg4LmPdbBRJhWgOimAr
         zp+lw0LUY1N2mcAArISgKRq7WB9JEUKx31xJlC8K2jmzH+J4ubza7yCg6jjqjoXcOeol
         RP7jviAxQtU/kHdMLN7e/VpbMa1MXvrGQD7Z6h9UemXt7Dlj0wabOA48K0jzIsPMoJcN
         Nn8K+Qp554C3ljROErGNLIy5Y7MyK3p87og7dGJoq85FgE5i7kG1y4RBkJypnB/AozWn
         cac3bhW7QCRu+yZ2xQjh5owiIXeZZsDTwUtFxQy+TJoyxRrtgb3ADRIWcF6V9ObJVwOS
         xwtA==
X-Forwarded-Encrypted: i=1; AL+hErFPtLG9qWFl2kVGRk1tw1WOzUGqXGuAwLB0B0EOEArp1jPxg12krC6Ql0pjE8G6FPOYO/WwYPMgyZeg9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQL2Zoz7KjSpxlrYUSHYmPm0MU2oXn8HU8ntvew3qF2z/y/0WP
	4NvVrLkOiEI2XBNTUf2f+Bmeh5oafGmAWE4MKr+GbUbXRGHVkxz5a16Q
X-Gm-Gg: AZFdTZc+hROKN5nbNqe5cyqqS/4AibkjfH4VM1cjfunGfbOjo8wMo0kpn2QzuBert4W
	nyyjnZuv5qq9J0+aIucuc39TfI8J84t10X14TDwBTgREy88jut93wg03zqpuz9tnVJa3oSdXeol
	RpfmNmT1NDb3Xw0TpaPh/ugzOqD4nRtRX8xyYdvQ8g7u7HYYYG8XMjJSwa5rIT83h0yz3im+3Z/
	zNFr+QE/dZOQWrA7tx3LdQa3YbE+R/HmeAYFGhZx6ZV8uhTlxBKA4PY3tKvICoKwiKRL0YB/aFu
	llrQ04G5+btV8dlLq+XTQvu2s/bMCKZpxfKqo07/1vGstM4+2ApMuZVTwDhElkGeqXCINZEWdD4
	KR76cOiBb/WtYUE9rdtqtkiHLP4adzHVoUTNsk+NbDGxVynz1fsFZYyT6t9G70pjfBKG6J5AU40
	U2Mc1R1ayXXCEzPz1aen/3UQxYNP63YXvTnVMGICG8bpe1baJMKOqkKp/KMJXe7h1WyjrM+a2nm
	WAYJLIA+q/EfCLNO6rX9mcldGleZWJfTmf/0CiU74K97xzuE/Ok1UH3wMH26GzCsa+f0MWoVvI4
	TTNEpTOPqW/wdJrp1c44NWCrXLBFycOLWuBYQYh/lg==
X-Received: by 2002:a17:90b:3b85:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b8e0402566mr1072096a91.7.1797078812303;
        Sat, 12 Dec 2026 04:33:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm8309032a91.2.2026.12.12.04.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:33:31 -0800 (PST)
Subject: [PATCH] drm/tegra: Reject non-linear modifiers on the cursor plane
From: Alex Guo <alexguo1023@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:33:27 +0000
Message-ID: <179707880738.2590764.1361936389918171249@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list

tegra_plane_format_mod_supported() is shared by all Tegra planes. For a
single-plane format it returns true for any non-linear NVIDIA modifier
(subject to the sector layout check). The cursor plane, however, is
registered with only linear modifiers and has no code to handle tiling:
tegra_cursor_atomic_check() does not look at the layout and
__tegra_cursor_atomic_update() has no surface-kind programming.

drm_plane_has_format() uses only this callback, so a framebuffer with a
block-linear modifier can be attached to the cursor plane. The cursor
unit then fetches it as linear and the cursor image is garbled.

Return false for any non-linear modifier on a cursor plane.

Fixes: e90124cb46bd ("drm/tegra: plane: Support format modifiers")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      DRM_IOCTL_MODE_ATOMIC / SETPLANE / cursor ioctl -> drm_atomic_plane_check() ->
      drm_plane_has_format() (drm_plane.c:926) -> tegra_plane_format_mod_supported()
      (drivers/gpu/drm/tegra/plane.c:103) returns true for tiled modifiers on the
      cursor plane (cursor advertises only linear_modifiers, dc.c:1205-1208/1250) ->
      __tegra_cursor_atomic_update() (dc.c:1005-1052) programs it without tiling.
    
    Similar fixes: window planes handle tiling via tegra_fb_get_tiling() in
    tegra_plane_atomic_check() (dc.c:759-767, hub.c:447-461); only the cursor path
    has no layout handling. Commit 28c2490458ca (rockchip vop2) shows the same
    pattern of enforcing per-plane limits in format_mod_supported.

 drivers/gpu/drm/tegra/plane.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/tegra/plane.c b/drivers/gpu/drm/tegra/plane.c
index 2148b0c59815..454d6a4d484b 100644
--- a/drivers/gpu/drm/tegra/plane.c
+++ b/drivers/gpu/drm/tegra/plane.c
@@ -109,6 +109,10 @@ static bool tegra_plane_format_mod_supported(struct drm_plane *plane,
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
+	/* the cursor plane can only fetch linear buffers */
+	if (plane->type == DRM_PLANE_TYPE_CURSOR)
+		return false;
+
 	/* check for the sector layout bit */
 	if (fourcc_mod_is_vendor(modifier, NVIDIA)) {
 		if (modifier & DRM_FORMAT_MOD_NVIDIA_SECTOR_LAYOUT) {
-- 
2.43.0

