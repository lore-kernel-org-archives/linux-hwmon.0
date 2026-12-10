Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932889;
	b=LuNNNTrKj0+vdzfgeNFZY6pwtOZ7K1744Q6s32tZVhG2dlY/t3m8RIpwZ1vKcIphSBIp
	 N8d4lQ/0EOV8r2q/4kcHPi6mA2dsqx8Zg51VN4wEWxciXxJVWg7Up7zowb6q/m3T+wnhe
	 2M+sFQgwjSQ46KAktkJbG/yPHJWEND0PddhXY23ZnOKU77LAZ6RolXQ4lvFAmlm0/6bfa
	 PiNyOOpJWjD67CjJVhjrJpm38/B6pc6kxcAYhjmZKKMK4Kx3KVrNsh6WfySPtolrj5Cj5
	 Y/UraMa9qDa/UmUamkn4AfSIgLWWpq6agwS4xeQRhrABdnm4Lh/cG7XeUXAHE6O6GKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VAYEVOqJwJigeTJbkh4A2FjbusFwyxcCDdRJ8kFTEZw=;
	b=UH/CCD5I3oSfG5iL0P8NAAlU+H/dygqFfsIIMn8vwr6Z3xCdDkITMg0WGqfiMDzbDn0V
	 TRgkcOiZ5K7WP2ep2l/3aqK3ClNOoJrZz57LV/T6XMFPBuCz5qTooLTuOUhg01nREmBRq
	 hETfuDd0zoA7yyd3LF9o4VX6xKSec4+Z0YrZg/we6+Zy0g82sCWPZRSw3ONhVj3XWILzy
	 XZDPVkr1vH2u+nkhSlJkNn9o7ho5QKorkD2mSvhbqkbXWakzvPuNbzHaTNI66hfXSjnS0
	 lZ6CMGw4rIYkK7+m731rD2/g2qIuEaT8dR2hLi0Azs2fW04L6FCfl8hxs8qFiNS6c1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKKyzV3U;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F987606A688
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 20:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F987606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKKyzV3U
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55abbe80d3so31644066b.3
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 12:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932883; x=1797537683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VAYEVOqJwJigeTJbkh4A2FjbusFwyxcCDdRJ8kFTEZw=;
        b=jKKyzV3UzMCI8AmX3Umvwnck5lIGfTk1mJvKMfnD0whsDQeDd9qs5jHJURZLHQrM8O
         sJRCZurWTD2ADm/VIRUYSyBpEajhwE8mBITgC5twuJvXrot7r64ZY43Npe5RLX6byT+9
         tNin8uxeNUPx1k6HnJL1PJbKeZNNMPKDa/pT9X6rGzZr3CkS0HIgYHrXmQceH+qMAGnW
         cfC3ZkBmMq8Kiq+UlKwBWSX1KX31ZHhNmRCS8HjPagoNMgXnaWP+FSKwhoKB3ZtcXJc/
         KqB1VXM0k9EQr2b50uW6la35ddHvD2x5TxOBrhRXTH6/WKeQm1QSDhSq6lUav8vQsF27
         ilCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932883; x=1797537683;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VAYEVOqJwJigeTJbkh4A2FjbusFwyxcCDdRJ8kFTEZw=;
        b=tugYeettafIaDhMC9WVdWr3qoA2HmKXglZj0DcAUTGRKobiy1+kRu5nV2Ajfl/ZxqV
         wfdshZlZ+vwJ3JhaapxrN695Ju2hBPCqNMtnX4iQT02dA48RVfKHCI638wvvfHATENSc
         pA19ZLqyERF0LdCjpsm0MeYJpcqDIfBUhWfH9ODLiHPis9wVNCdoyVPZWu67G/2fRHp/
         j32BBGU8W5xkONyOJwwVkb6F3HvxYgJCQPt2HcQCHvhb1a+wByEpFKCMwSsxZ8vLqJ2R
         fZkX4lggMM9uiRlyPHllgPmc8OkU5Q2L2WkLRw0abZIPy2FokUWq3kIAZPzAi8uWFY7G
         fz3Q==
X-Gm-Message-State: AB4q+uHhp971KghhyLirXGEbVz5syLaA+FAdZbw6F0QjnZY3Nwj7VxVr
	dKt5vVL9XGZWC91BTMhC7Zf6qGsTwV/bfvftr7jEVr4g8+SiDTs4rI7oFRkkc2Wz
X-Gm-Gg: AZFdTZf6UR1181KFztkm9DUd0bo4p0dVHBAy/N7We6SFLvZDBSJkKTyGsQjBzM9szYl
	AXaV43gaPAuPs42c/m8HMWnWQeOGVRcW3WbiIJJn21NNci+usy0sJ425bhUDpD+cqlhl8yF15XB
	/zFmavuSk5LGABpt7vlh6k8ayjiGeWDKA1nMGWUtv3//qf8cNmZG/o+DZN+w0LDbyzpIyHH9puU
	sbafRa7neDKTD5vK9uwwb38iB3WuICa/f/GBw+YAKKdpEXMM0VGJogf0p4UE0WBwoIptWRsTvMP
	BxfB/SgCYijfogQNJd+4MKCjVXDez+iwOrM2wrqOo5F+rJGcZoNfQKgXmbCmYbLLN4LCw233qma
	V0wHgyjpYvIW1BPpDDAoZnArX1YcZ2VAUvh2YGfMSipq8g6ASaw0dIOCzCewaY3m6vU5nvPS0ud
	HPuYzM1xfXGHcuSseEhgrxZ00h6zvX7AqA48EXtTiUsmAdtwcUAYHc6XkDt+O2tW3ioz4OcOhGd
	tpN9AZyp7wyDvEwh/EoN/2/qLCXF9wSlxYXMcGCBdOwYUUT/Jr6/9Dt+Rlno7gBTTWgou1+34D2
	K/N3zcINQ2bzMFugK8FHeGSSdz9PaBWM
X-Received: by 2002:a17:906:9c8d:b0:c55:6817:dd2f with SMTP id a640c23a62f3a-c55d10feb0bmr20798366b.17.1796932883202;
        Thu, 10 Dec 2026 12:01:23 -0800 (PST)
Received: from CachyOS ([176.88.125.40])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d097d46csm9265866b.40.2026.12.10.12.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:01:22 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Add myself as reviewer of the coretemp driver
Date: Thu, 10 Dec 2026 23:00:53 +0300
Message-ID: <20261210200053.1232375-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The coretemp driver is marked Orphan and has no dedicated maintainer or
reviewer. I have been testing coretemp changes since October 2026 and
reviewing them since November, and have a hybrid Intel system (Core
i7-14700F) to test on.

Add myself as designated reviewer so that I am copied on coretemp
patches. The status stays Orphan, and patches continue to go through
the hwmon tree.

This changelog was drafted with an LLM-based coding assistant and
reviewed by me.

Signed-off-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
---
Hi Guenter,

My coretemp work so far, for reference (the October mails are from my
old address, ycistak@gmail.com):

Patches:
- Document sysfs numbering and label meaning (8e9bd28236e6)
  https://lore.kernel.org/linux-hwmon/20261015171759.704526-1-ycistak@gmail.com/
- Remove unused for_each_sibling() and name_attr (in hwmon-next)
  https://lore.kernel.org/linux-hwmon/20261120165926.579575-1-asafbertizlioglu@gmail.com/

Testing:
- Fix handling of isolated SMT siblings (37c1974a0ec4); missing sensor
  reproduced without the patch
  https://lore.kernel.org/linux-hwmon/20261018205140.34668-1-ycistak@gmail.com/
- Your "coretemp fixes" series (0f9c7ed3b500, 95638f1f05ce,
  9a6aa085c94c); regression testing only
  https://lore.kernel.org/linux-hwmon/20261031191059.1425111-1-ycistak@gmail.com/

Testing and review:
- Fix missing sensors with uneven core counts (19ed1ea2376a); bug
  reproduced in QEMU, regression testing on the i7-14700F, v2 retested
  https://lore.kernel.org/linux-hwmon/20261204163014.194618-1-asafbertizlioglu@gmail.com/
  https://lore.kernel.org/linux-hwmon/20261205111622.100456-1-asafbertizlioglu@gmail.com/
- Keep core temp_data on a list (in hwmon-next); hotplug and module
  reload testing on the i7-14700F
  https://lore.kernel.org/linux-hwmon/20261207140858.152531-1-asafbertizlioglu@gmail.com/

Review:
- Pointed out that a coretemp comment touched by Juergen's msr patch
  was already wrong; Suggested-by and Reviewed-by on the resulting fix
  https://lore.kernel.org/linux-hwmon/20261123133338.39023-1-asafbertizlioglu@gmail.com/
  https://lore.kernel.org/linux-hwmon/20261125141912.120978-1-asafbertizlioglu@gmail.com/
- 6.6 and 6.1 stable backports of the -ENODATA fix
  https://lore.kernel.org/stable/20261204155635.67418-1-asafbertizlioglu@gmail.com/
  https://lore.kernel.org/stable/20261204155654.68274-1-asafbertizlioglu@gmail.com/

I use AI assistants for test scripts, code analysis and English drafts.
I run the tests myself, check the results and decide what to send.

Thanks,
Asaf

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ffbaf454866b..0f578890c8e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6909,6 +6909,7 @@ F:	drivers/firmware/coreboot/
 F:	include/linux/coreboot.h
 
 CORETEMP HARDWARE MONITORING DRIVER
+R:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
 L:	linux-hwmon@vger.kernel.org
 S:	Orphan
 F:	Documentation/hwmon/coretemp.rst
-- 
2.56.1

