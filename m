Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185193;
	b=Yy5a5lyMvwZaH+TbONAGcX/xkzYpxy8WAVGqDTwN3OOu8z8/Oq3lUd3zyn2QJ+PDhG3Z
	 Zyp8VVwPhjEdtLKTR+SBACesQ1OlHR/zSMxJzvMRwnp61wV1oEij0z3tZCN0D45nUPF8M
	 R/Z2DcCds2QGvYREqFtMobWOHrIY1AHlZPPJeQJzp+FR5OiRQ9JjOyNv8MJStEzAPtDTE
	 K8/oYpOILArZ8FiIuX+CBcAY86cD9TCDHo+Ci3V+Nn+yqruaLVX9z7WGyiW1OL2RwaACy
	 WMl/8bY1F02C5ANaX61bqj1srM+3XLGUdaLLmjG9E5h8/1WYfu5A7iqv0c6bTIID6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xo7bKFh4n29wD1bVZVInORqSbQa9ialW35Il0bdkS+I=;
	b=em5tgVxppYQTf9VqyNAoaYvZ5k2dmH2FfFtTqJhEmuDq8Spf4ZB86Q8uYsQR9zyeqoZ6
	 Ko5+DUAzYwGvJh/3r1v80SoCMN5ksi1a8N+59csf05gKqVzvJIPRMm51o4toVY0g1DZ8t
	 xnRtBouDAJfV1tm9uQT9L3WGgfraV0s2bGDU3uTpcV4gUMVZBpKTtJ20uROdBBzPNCoF2
	 r1uYap13HwZokUDLaa+AMCAHBEubUOuHeP/zKml6pRE/zy1Qd2YgDBhcDQAcPAyXyw1oH
	 KAVULXCKKuCTNi+4sX0Sxc4gzoXkIYaGYmkzFo7E5RI5GmzyV+QX44PZEYUQnCL+mAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTBNUL9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1C6606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 25 Dec 2026 07:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTBNUL9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41531F000DB;
	Fri, 25 Dec 2026 07:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185192;
	bh=Xo7bKFh4n29wD1bVZVInORqSbQa9ialW35Il0bdkS+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FTBNUL9NyyxS9CGiWHr4j/bdRCjxfIZksTuJsrXoYnGsWJT8YN2YEeMGyd64dJY35
	 f86yIQYcSuhfZedCgDfd4zOhymbzLU0k8eyXN2/JGkaO3pQh0krp9GeFN5ifjBL/KF
	 Yzzjtso7ecVafePwkkTmjPEz2jbg8EqlJmklSJ10QSdbY98MHsPuBndooD/6RJRwEy
	 DmBhk3vbRICfDwWBDVbFSox0VHezZqSSKsM1jWp5MHytojusAvyOUF8XDIqOKHnB4s
	 d5yrL3aDNPwOhxvuTnTdHRuVRH9e6AxL9nMUU/w9GWoiOSgyuJ8+5uQ2TwFXVpl65t
	 x50lC7qy9MXww==
Message-ID: <sashiko-outbox-288016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] hwmon: Fix mpq8785 issue and add support for MPS
 mpq8746
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261225074131.1915454-1-wenswang@yeah.net>
References: <20261225074131.1915454-1-wenswang@yeah.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 07:53:12 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225074131.1915=
454-1-wenswang@yeah.net
