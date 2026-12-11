Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990780;
	b=rAj2Kvf1KuiDQqiVj4SjBA8dCNo6PrbqBjZeJC1Ki91tcJ1JxZceLl5Gs6iWGRhdfjwO
	 epQbIqPM1pc5jIKw+1h6ra+eUdsLzp7xZRO7hBYMClrgAEBXEqZcRCMeAA+ZI4hC+vkv3
	 wD1HgRxXSadMOLq+6j9rdOej230iPVROFgHjlpW6rX6dN7M7xKp0SMsWop7DiqgPRnE/6
	 w22oJiMQZ+HZ8NKmBu/nHZhppHM3PJt74eOifV6x7cuUsSCuwlwES272TPBXbgYHSmQYO
	 Nsiwkrjof5udWWYkS3FKPR4O7mhWIkcSD5T/nu42v/kijTeIFnPJqEoKwOWcSFJNyjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
	b=B9W5aaFYyzV1A6u/hjRsqkNmlXbQ+Qzkk4RfSQgME4V26pYVUzk+OUyxtEWlIFOnOyea
	 GZUSRFzVr4l9iSztOQYmJpHQAkY47Pt/MfMTcedCM7kjH+LPsQ6CALKQylDk6JKUOz4/K
	 BvOeE77ckyOCPwQUckGFJCHK6lM3QQuBTgH4ilaoJ3J2911MGb/q4KqeFF2tVGSC5v4Yo
	 2DqqhH3VW7Mi9d/7+Z7p7dr3G7Jmrxedgl+cl5mB6PyqbawqlLUsSp43be8EEEkIIQ52c
	 mn6oDB/PHfTQfFHK6rwcMHOvIGrDZoAwUUywdMbXimaooTKGa/VWxc5os6BPiwU0ARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDSTG+m6;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1BC606A31A
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 12:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDSTG+m6
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1150684a12.2
        for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 04:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990778; x=1797595578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
        b=LDSTG+m6SLUa/QhDDMhkxOdsOd6ygwyyExGvURWGyvaBJOQg2jEeYw+clbZ5yGjrz7
         IBGbNaOGUGNGHTgb6DEDSP4H6+oaMVmFU++3+O6w8roXNrFNUXeMzb1+WD0P6lv5r3hF
         zLChF3JBupKyghCKtS1DHHheVhF3+QxeeLjhZKpi1VTGbsJbXX/boLrWfUMCp7vJxQYN
         YUdSG6PmpvrwoVCtSVdu9bVGWnX24BWe2Se4Ygjn7rcsolXaogD5u5qMrvpNQzNOdEKk
         aIW34H6KI5DMnhOUdSJenInCG5VV9vzcAr9pEum67Y0Q095Szgx/DbAH2HSDcSd8Z9L9
         QuBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990778; x=1797595578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
        b=HVFzR6G2qogWcq+ApRKVlJfCtwwStWxAkUuSR3iHUkMfUNaiVCCDrXR11s94Lf2D6m
         bv2+JOPkWRwTLf1XHf3wqNsCGpRmjohvaoECnu0THjBwceunHExwC7NPTiz7b9Bd509O
         1nddPFjsd0+pmRputT/6ZeRdI0yz+965jwEoJfRXVNGYgERbOUvvsqHz74Tij8kwMP70
         goibApR+pBztkp43/+n3IfOXxnywL4VssRVOhZeK0AdjrZLxKECw8opH5w/SN9w6z/6m
         GKqS77UrwwhCJEN3ixWyHeTD+vYcatYctPwDIY3WeZJEOpNHYyHy9sOhVd/eTfjCG8MF
         3xfA==
X-Forwarded-Encrypted: i=1; AL+hErFJ+DRRzTDoyECltWf8ALiPPxxWDKDm74g3GvjTHwYnjrcZRcEXNvQ5gswDdgcK8j2O6YAowe4JrmcNSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXvZGJDVYdaPF3B6pFN1+6M7J9fasG1n1XPgMgqV4W8kd8zHwZ
	dfFeXYk1jF2lPjTEGgdwsc/rQz+grhXv98CAw+yAmxIcp04qYC4aYS16
X-Gm-Gg: AZFdTZekQj+wb/ZgMp7vuH1Ww2hhlETRW9KkMpPjtXuEytJBMSJAbgijr5aBAMs9OtM
	eJFxR6Y5q4iC7mEUO/4MSLa/9Xfi6tx7sYOO4DTFaf34lg4WKt1JJQHKJJbZ0LXXg4o1QGgZk2+
	99hMCNS2mo3HbGLPXXZ5JE+PGJ/sKqpIlWUk95PAXn+2oQBdmItB2B90GMtFwbcMJI/cyDeqUdH
	QYk0ISofwP4p5sXEG1B0/ZGDtT3beMfiJAfpGDpt3ATuT+SIlGnSAyWKnnZhBsgTpd/JsFrrYp1
	5IVgYTQK7VFmAMltLN1JV6Tr3QqGP3MbCIparrC0RdjINtvnjMesj+Bp5CvbAZbG+Xv0kEnP08c
	QpZTHBkpYY7Wxf/GnhrgFVSVENSEEdy38+eFuIZtDvFAO6FjBsQbOrREvogyrTf1tKg98NR7kJD
	53q6oIOQ5+JQ6ogSADVn85XZAYD+fn+6Ocl9xE7mlerHkBk4XRAXnoEcUQkoRY093qOrkbfOXkH
	6jbDQpJCLMKjv9Np+LLKIsQOVDgsov1eud2Bqdc2Ch0NbsEs8j2p+4OkMDzV2m85cMKzl/F1ygQ
	++aV7CpZKbYhWJ/kScn9eoqY0kw+RlLK3aQwL9waHLmgidpJTVkXKqqh3HqgHhpG04WGNBuaSsA
	rCtAwg0QlQg==
X-Received: by 2002:aa7:d34b:0:b0:6bb:2049:ca80 with SMTP id 4fb4d7f45d1cf-6c16be0ab11mr1027295a12.25.1796990778178;
        Fri, 11 Dec 2026 04:06:18 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:17 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v1 0/2] staging: media: tegra-video: vi: fixes before moving to /media
Date: Fri, 11 Dec 2026 14:05:46 +0200
Message-ID: <20261211120548.152463-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Sashiko reported possible preexisting issues in my patchset that
converts Tegra Video from video-centric to media-centric. This
patchset fixes them before migration to media subsystem.

Svyatoslav Ryhel (2):
  staging: media: tegra-video: vi: Run channel_queue_setup() when
    *nplanes is non-zero
  staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
    queue is busy

 drivers/staging/media/tegra-video/vi.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

-- 
2.53.0

