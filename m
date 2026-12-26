Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270559;
	b=l5junOknJ12o3uQ+C+slDw4CQZWAi5fiKYYp1JUvqAVIYwsPUq/xU5qsWTyqPI7QkH5l
	 emXmiCq41c7wVvc4VYA4skcSXJlJHfRxh7liWFbLMHUcpIueDkZDFimDi1o7gFd2ZW1nu
	 z7+P3YtBSzvsNRWLuG3j2HMysXHTMjJpbfIKp/XH0krwRiKv2V7V8+1E2eBDMUDvQA/GY
	 Yy5C4qevpL3vbCsFokeg16ZHRyfJryN+3jRt9yd1YCrirDRinxXcCRbf7EndO6HA0uTfG
	 Wz2+jI873jCUWhcjGZdsPCVbfvJvBJ3Smw9lmtzXWTAPpyZQXnDadNvAEym3YkjVXdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kZBI0CWMsGM3TyRpfKaAFFavu/Sb9YQSTLpwthdVXKk=;
	b=NGkZi21V8Khm2UTsPnRQUNDwiJCdaguxCMqjPxPkst1C4GucbhscB4VZVH2B5YgOOho2
	 MeEIQ0vmZ6bNoZb5PAJgwtcyWCE2/n0tESgXOZpEmOSuy7FbCYO7ozIqz3F4jdoOhdHwL
	 vykHSn/QQ5c4R1Go+zlNRs/j9xIqbWeL2arJzn7z6FyLG3oi7vjSjQ7v699LLeE3N3NaU
	 +m3ZHU0GPZeR3qGPIeNZf7NMuE268lFFUeEDFW1VCxHIwZEILVPbLKxndz0GvkoxTRT4w
	 CBgtCYdc6KZUIUFqUdzL82ydSyydZjVLfzh9OB4YKAv/EwBlkWlTiIAEtYntaqXImzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPqhj7q3;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0F1606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 07:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPqhj7q3
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-89d6bd67045so2015123b3a.0
        for <linux-hwmon@vger.kernel.org>; Fri, 25 Dec 2026 23:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270558; x=1798875358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZBI0CWMsGM3TyRpfKaAFFavu/Sb9YQSTLpwthdVXKk=;
        b=MPqhj7q309nFGuOy8QZINXw4qfWMlHOztEP0DFobkkHei+ztWUvstwYAz2oX7zHrDN
         UzMODZkwLB368Pgi6j4gIQ65mz7mdmJz3H9qq3sUf2apGUxx9GD5pxxGKpcNGExfsC2O
         r7wlmei8aiDejfhPlf0U3bP+FJ5k+wnaj4aXv3Bfp9lFnb7ELJy/Em9pKxcd2+IPJVu9
         IaMYW0EA8I8ElvJFGhuIPYAjNh7GWvLCXvFn/rGAkPEor962imLdNSGyug6RJfYyYVNv
         IVz6RfUglSQpWhr4aALkLRIsXoPxeeJY3u4baPj6a26X8PcjN9Fl0vUK26PpnBssPzhh
         1YFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270558; x=1798875358;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZBI0CWMsGM3TyRpfKaAFFavu/Sb9YQSTLpwthdVXKk=;
        b=skT6y1ynT0taX2ckmBQHdkcnKOpM+yetDv7yeTaytbQ5bXw3ikhQELdHKKch9iZv9r
         feFo8+L2MdPNnrplYpdg2r2siLgR6o3GsOKEwYL5rqmro5nMcUg6AW630Yt3JS8nd7L2
         3KCNuzpsg+MySUv2L2DiFyxlQgBNRrX2l6ONRO69WPInrfnOQ6sNPlab1vI0YKRseOFa
         Coa28UDLb22JfiH6wkxk3BN95r+SYjRT2g585ne+G2GYVOzl3pcpecy3zT/fCjur6tzi
         BOfWTqknsa89Ff0oCtd99Hz/GQmH49m2aOMY59+35fgcQ2VLwRB92dQ9aHR8dGcMcNme
         oc/w==
X-Forwarded-Encrypted: i=1; AL+hErHEm5M/r557GWSMKzD0+kzndd6DgQBv/GsFeH3F0LLGZ8u6CndgPcV8al7KHUbe041PLZF3/rxN1n11jQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4hHeW6EmJSuVDcxYQGCREDnE0yU2CqImRAbMg4wP9Kb7d/3V5
	fENX1qCpL5qIsQ1alX0Zi1Ti67Kb6lZlSrhS8tJBF8JEK4F+TuzXvn6F
X-Gm-Gg: AZFdTZcNhnUvovr38u1RGSXe/69nCJN7CDZCBiChG+1d88C/WLHb5Bq9/VPyl/ZSVig
	LtD4ev+1JtRZMA9875LwNbOQeGX4I+jjvfmEomazFia0e+qBjoTGZ3uvbNwVkwK9LgDrvpzHAAF
	3kXrwnlvvWOoSIplAf1chx7o1Mlts09/QOSF5D1ntUeog2P85lBfJazU3VwdY+GHzNccfOVUdUM
	DbkzGfgbEOriqaiKm66MKII3tq5THa8J3KnL2CxmfNrf2v62V8cfs7PXNYd/qUm+o57xlnB8OLu
	3puQo4e6IDC83xqAcT44vDenKNaCvHSkeHbx25x/hVaVyYlBcInNjjFmL7SRsi4rdGEs4Ye5zMr
	68ReJN3mJwkL2DhIQa6CZeeNpp4FcAOYVPOhCBfQiaFo2NO9EZDwmqFG0dtaFnxbPQZNDo6wyUN
	bP9pQveCszY7T6fqSi1ZYdayhdD2ia5NP4ZIO98km/lXiKg5JriHz7q5jpTYqogqRUKou26mmlq
	x2+2dn8mwnzJMCzxQGRCN8R1XrYKiKMRq1HNDJAV/NFIITHtMjFOK0mtqvOP4jnWH39ijXsQ8vq
	cfUOW08jbQXtU3chQvRe8FDILQGeNoX9NKYrMIh0gkng2MtLL19l4Lw4xuGSeJ/X3/NSNma6IB9
	s
X-Received: by 2002:aa7:9319:0:b0:8f2:380a:6bf3 with SMTP id d2e1a72fcca58-8f274d98c90mr8458391b3a.6.1798270558018;
        Fri, 25 Dec 2026 23:35:58 -0800 (PST)
Received: from localhost.localdomain ([101.97.81.238])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm15953401b3a.20.2026.12.25.23.35.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 23:35:57 -0800 (PST)
From: Ximing Zhang <xzhangjr@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>,
	=?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Add Ximing Zhang as a coretemp reviewer
Date: Sat, 26 Dec 2026 15:35:47 +0800
Message-ID: <20261226073547.11679-1-xzhangjr@gmail.com>
X-Mailer: git-send-email 2.55.0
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

MAINTAINERS has no designated reviewer for coretemp. I fixed the
driver's handling of isolated SMT siblings and reviewed and tested
the patch documenting its sysfs numbering and labels.

Add me as a reviewer. I can review CPU hotplug and isolation changes
and test sensor removal and recovery on my Core i7-10510U.

Signed-off-by: Ximing Zhang <xzhangjr@gmail.com>
---
Coretemp patches

Fix documentation wording
https://git.kernel.org/linus/bf74d14fba4d308d86ac42093e8d75ea7674d620

Clarify attr_size comment
https://git.kernel.org/linus/6a9ad0ac9bd6f4234f5e468850e9f1e26707e37a

Fix handling of isolated SMT siblings
https://git.kernel.org/linus/37c1974a0ec4ec4624a270291a179c53f8f4fbca

Fix handling of isolated SMT siblings (6.6.y backport)
https://git.kernel.org/stable/c/abb28e7908b15cb903804668e81d990aee290b85

Review and testing

coretemp: Document sysfs numbering and label meaning (reviewed, tested)
https://lore.kernel.org/linux-hwmon/20261018163654.45358-1-xzhangjr@gmail.com/
https://git.kernel.org/linus/8e9bd28236e633238a7773c9dd809bd87a4db1c2

ACPI processor thermal: Recompute the frequency cap when boost changes (tested)
https://lore.kernel.org/linux-pm/20261108071225.54656-1-xzhangjr@gmail.com/

intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online (reported, tested)
https://lore.kernel.org/linux-pm/20261115085234.40661-1-xzhangjr@gmail.com/
https://git.kernel.org/linus/a636989f93b4f70df0e44dd3025ba13c05266053

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6899,6 +6899,7 @@
 CORETEMP HARDWARE MONITORING DRIVER
 M:	Aveline Noir <jm5905938@gmail.com>
 M:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
+R:	Ximing Zhang <xzhangjr@gmail.com>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/hwmon/coretemp.rst
